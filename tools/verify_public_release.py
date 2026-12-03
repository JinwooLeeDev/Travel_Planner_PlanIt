"""Check public-source hygiene and compile/test the actual JSP configuration code.

Requires Python 3 and a JDK. Does not connect to a DB or print credential values.
History findings are reported separately: a clean working tree is not clean history.
"""
from pathlib import Path
import os
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT)


def main():
    patterns = [
        rb"AIza[0-9A-Za-z_-]{35}",
        rb"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----",
        rb"jdbc:mariadb:[^\"]*\"\s*,\s*\"[^\"]+\"\s*,\s*\"[^\"]+\"",
    ]
    tracked = git("ls-files", "-z").decode().split("\0")
    for name in filter(None, tracked):
        path = ROOT / name
        assert not (path.name.startswith(".env") and path.name != ".env.example"), name
        assert path.suffix.lower() not in {".pem", ".key", ".p12", ".pfx", ".dump", ".sql"}, name
    for path in ROOT.glob("*.jsp"):
        data = path.read_bytes()
        assert not any(re.search(p, data) for p in patterns), path.name
        assert b"e.getMessage()" not in data, path.name
        if b"travelConnection()" in data or b"travelSetting(" in data:
            assert b'/WEB-INF/jspf/config.jspf' in data, path.name
    for name in [".env", ".env.production", "private.key", "backup.sql", "app.log"]:
        assert subprocess.run(["git", "check-ignore", "-q", name], cwd=ROOT).returncode == 0, name
    assert subprocess.run(["git", "check-ignore", "-q", ".env.example"], cwd=ROOT).returncode == 1
    print("PASS: source patterns, shared includes, and ignore rules")

    code = (ROOT / "WEB-INF/jspf/config.jspf").read_text(encoding="utf-8")
    code = code.strip().removeprefix("<%!").removesuffix("%>")
    harness = '''
    public static void main(String[] args) {
        try {
            if (!travelSetting("DB_PASSWORD").equals(args[0])) throw new AssertionError();
        } catch (IllegalStateException | ExceptionInInitializerError ex) {
            System.exit(2);
        }
    }
'''
    with tempfile.TemporaryDirectory(prefix="travelplanner-config-") as temp:
        directory = Path(temp)
        source = directory / "ConfigCheck.java"
        source.write_text("public class ConfigCheck {" + code + harness + "}", encoding="utf-8")
        subprocess.run(["javac", "-encoding", "UTF-8", "-Xlint:-options", "--release", "8", str(source)], check=True)
        env = dict(os.environ)
        for key in ["DB_PASSWORD", "TRAVELPLANNER_ENV_FILE"]:
            env.pop(key, None)
        def run(expected, extra=None, status=0):
            result = subprocess.run(["java", "-cp", temp, "ConfigCheck", expected], env=env | (extra or {}), capture_output=True)
            assert result.returncode == status, "Configuration scenario failed (details withheld)"
        run("unused", status=2)
        dotenv = directory / ".env"
        dotenv.write_text('\ufeff# comment\n\nDB_PASSWORD="test#value=with\\backslash"\n', encoding="utf-8")
        run("test#value=with\\backslash", {"TRAVELPLANNER_ENV_FILE": str(dotenv)})
        run("override", {"TRAVELPLANNER_ENV_FILE": str(dotenv), "DB_PASSWORD": "override"})
        run("unused", {"TRAVELPLANNER_ENV_FILE": str(dotenv), "DB_PASSWORD": ""}, status=2)
        run("unused", {"TRAVELPLANNER_ENV_FILE": "relative.env"}, status=2)
        run("unused", {"TRAVELPLANNER_ENV_FILE": str(directory / "missing.env")}, status=2)
        dotenv.write_text("INVALID LINE", encoding="utf-8")
        run("unused", {"TRAVELPLANNER_ENV_FILE": str(dotenv)}, status=2)
    print("PASS: Java 8 compilation and 7 configuration scenarios")

    revisions = git("rev-list", "--all").decode().splitlines()
    hits = 0
    for revision in revisions:
        for line in git("ls-tree", "-r", revision).decode().splitlines():
            metadata, name = line.split("\t", 1)
            if not name.endswith((".jsp", ".md", ".env", ".properties", ".xml")):
                continue
            blob = git("cat-file", "blob", metadata.split()[2])
            if any(re.search(p, blob) for p in patterns):
                hits += 1
    print(f"HISTORY: {len(revisions)} commits inspected; {hits} file revisions with credential patterns")
    if hits:
        raise SystemExit("BLOCKED: credential patterns remain in history; see SECURITY.md.")
    print("PASS: no credential patterns in reachable history")


if __name__ == "__main__":
    main()
