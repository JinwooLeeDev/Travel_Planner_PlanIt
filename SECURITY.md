# 공개 준비 점검 기록

## 변경 사항

- DB 연결 27곳에서 하드코딩된 접속 URL, 계정, 비밀번호를 제거했습니다.
- `WEB-INF/jspf/config.jspf`에서 DB 설정과 지도 키를 환경변수 또는 외부 `.env`로 읽도록 통합했습니다. 프레임워크나 dotenv 라이브러리는 추가하지 않았습니다.
- `plan.jsp`의 지도 키를 설정값으로 바꾸고 URL 인코딩했습니다.
- `.env.example`과 `.gitignore`를 추가했습니다. 실제 환경 파일, 인증서/개인키, DB 덤프, 로그, 빌드 결과와 IDE 설정을 제외합니다.
- 응답에 예외 상세 메시지를 붙이던 부분을 일반 오류 메시지로 바꿨습니다. 서버 로그는 별도로 보호해야 합니다.
- `save-schedule.jsp`에서 DB 연결 변수를 공유할 수 없던 동적 include를 정적 include로 바꾸고 `BufferedReader` import를 보완했습니다.
- 이미지 5개를 육안 확인했고 계정명이 포함된 `intro2.png`, `intro3.png`와 홈페이지의 해당 이미지 참조를 제거했습니다. 두 이미지는 과거 Git 이력에서도 제거했습니다.

## Git 이력 정리

사용자 확인에 따르면 기존 키와 계정 정보는 더 이상 작동하지 않는 값입니다. `git-filter-repo`로 과거 커밋의 DB 접속 정보와 지도 키를 무효한 예시 문자열로 치환하고, 계정명이 포함된 두 이미지의 전체 이력을 제거했습니다. 작성자 개인 이메일은 해당 사용자의 GitHub 비공개 이메일로 바꿨습니다. 커밋 날짜와 변경 순서는 유지하지만 커밋 SHA와 서명은 변경됩니다.

원격의 `main` 브랜치를 정리한 이력으로 교체하는 범위이며 저장소 공개 전환은 별도입니다. 점검 당시 원격에는 `main` 하나만 있고 태그·PR 참조·포크는 없었습니다. 다른 PC의 이전 복제본은 다시 사용하지 말고 새로 복제하세요. `.gitignore`만으로 과거 기록을 지울 수는 없습니다.

GitHub 서버의 도달 불가능한 과거 객체·캐시와 다른 사람의 복제본은 Git 이력 재작성만으로 삭제를 보장할 수 없습니다. 과거 SHA로 직접 접근하는 캐시까지 완전히 제거해야 한다면 GitHub Support의 도움이 필요할 수 있습니다. 작동하는 비밀값을 다시 추가하지 말고 새 키에는 사용처 제한을 적용하세요.

이력 교체 후 GitHub에서 새로 복제하여 기존 값과 삭제 이미지가 없음을 검증했습니다. 단, 이전 SHA의 커밋을 GitHub API로 직접 조회하면 여전히 응답하는 것을 확인했습니다. 따라서 서버 보관분까지 완전 삭제되었다는 의미는 아닙니다. GitHub Support에 요청할 경우 다음 정보를 사용할 수 있습니다. 사용 중지된 자격 증명은 Support의 삭제 지원 대상에 해당하지 않을 수도 있습니다.

```text
Repository: JinwooLeeDev/Project_TravelPlanner
Request: Purge unreachable commits and cached views after sensitive-data history rewrite.
First changed commit: cd9e5623ea9c357ba03653729034f9510903e284
Previously published main: c3f41c715ae8d115f4e78e6aea0c66bc30dd4657
Affected PR refs: none observed
Removed: obsolete database credentials, obsolete Maps key, screenshots with account names,
and personal author email. All reachable history has been rewritten and force-pushed.
Old commit remains retrievable by SHA after the rewrite.
```

남겨둔 지도 캡처·로고·배경 이미지의 배포 권한과 출처는 별도로 확인해야 합니다.

## 점검 범위와 남은 운영 과제

작업 트리의 JSP/문서/추적 파일 목록과 Git 이력, 원격 브랜치·태그·PR 참조와 포크 수를 점검했습니다. 서버 설정, 실제 DB와 클라우드 키 제한 상태는 확인하지 않았습니다. 배포 시 `.git`, 설정 파일, 덤프를 웹 루트에 복사하지 마세요. Tomcat 기본 오류 페이지와 로그도 별도로 보호해야 합니다.

이번 작업은 소스에 포함된 민감정보 분리입니다. 실제 서비스 배포 전에는 다음 문제를 별도로 해결해야 합니다.

- 일정 조회/삭제/장소 저장 API에서 로그인 사용자와 데이터 소유자의 일치 여부를 일관되게 검증해야 합니다.
- 현재 단순 SHA-256 비밀번호 해시를 salt와 비용 조절을 지원하는 방식으로 바꾸고 기존 계정을 마이그레이션해야 합니다.
- 게시글/댓글 등 사용자 입력 출력에 문맥별 HTML/JavaScript 이스케이프가 필요합니다.
- CSRF 방어, 상태 변경 HTTP 메서드 제한, 로그인 후 세션 교체와 쿠키 보안 설정을 점검해야 합니다.
- 원본 DB 스키마가 없어 DB 연동 및 전체 화면 실행 검증은 수행하지 못했습니다.

## 참고

- [GitHub: 저장소에서 민감정보 제거](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository)
- [Google Maps: API 보안 권장사항](https://developers.google.com/maps/api-security-best-practices)
