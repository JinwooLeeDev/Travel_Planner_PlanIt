<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8" />
  <title>회원가입 | Plan It</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />
  <style>
    body {
      margin: 0;
      font-family: 'Pretendard Variable', sans-serif;
      background: #ffffff;
      color: #333;
    }

    header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 20px 40px;
      background: #ffffff;
      border-bottom: 1px solid #ddd;
    }

    header img {
      height: 60px;
    }

    nav a {
      margin-left: 20px;
      text-decoration: none;
      color: #000;
      font-weight: bold;
      font-size: 16px;
      position: relative;
      transition: all 0.3s ease;
    }

    nav a:hover {
      color: #003366;
      font-size: 17px;
    }

    nav a::after {
      content: '';
      position: absolute;
      left: 0;
      bottom: -4px;
      width: 0%;
      height: 2px;
      background-color: #003366;
      transition: width 0.3s ease;
    }

    nav a:hover::after {
      width: 100%;
    }

    .container {
      max-width: 420px;
      margin: 80px auto;
      background: #fff;
      padding: 40px 30px;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.08);
    }

    h2 {
      font-size: 28px;
      color: #003366;
      text-align: center;
      margin-bottom: 30px;
    }

    input {
      width: 100%;
      padding: 12px;
      margin-bottom: 16px;
      border-radius: 8px;
      border: 1px solid #ccc;
      font-size: 14px;
      box-sizing: border-box;
    }

    .id-check-group {
      display: flex;
      gap: 8px;
      align-items: center;
      margin-bottom: 8px;
    }

    .id-check-group input {
      flex: 1;
      margin-bottom: 0;
    }

    .id-check-group button {
      background: #003366;
      color: white;
      border: none;
      padding: 12px 14px;
      border-radius: 8px;
      font-weight: bold;
      font-size: 13px;
      cursor: pointer;
    }

    .id-check-group button:hover {
      background: #001f4d;
    }

    .password-wrapper {
      position: relative;
    }

    .password-wrapper input {
      padding-right: 40px;
    }

    .toggle-password {
      position: absolute;
      top: 50%;
      right: 10px;
      transform: translateY(-50%);
      background: transparent;
      border: none;
      font-size: 16px;
      cursor: pointer;
      color: #999;
      padding: 0;
      width: 24px;
      height: 24px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .toggle-password:hover {
      color: #003366;
    }

    #idCheckResult {
      font-size: 12px;
      margin-bottom: 16px;
    }

    button[type="submit"] {
      width: 100%;
      padding: 14px;
      background: #003366;
      border: none;
      color: white;
      font-weight: bold;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      transition: background 0.3s ease;
    }

    button[type="submit"]:hover {
      background: #001f4d;
    }

    .back-link {
      display: block;
      margin-top: 20px;
      text-align: center;
      color: #003366;
      text-decoration: none;
      font-size: 14px;
    }

    .back-link:hover {
      text-decoration: underline;
    }

    .modal {
      position: fixed;
      top: 0; left: 0; width: 100%; height: 100%;
      background: rgba(0, 0, 0, 0.4);
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 999;
    }

    .modal.hidden {
      display: none;
    }

    .modal-content {
      background: #fff;
      padding: 40px 30px;
      border-radius: 12px;
      width: 320px;
      text-align: center;
      position: relative;
      box-shadow: 0 0 10px rgba(0,0,0,0.2);
    }

    .modal-content h2 {
      margin-bottom: 20px;
      color: #003366;
    }

    .modal-close {
      position: absolute;
      top: 12px;
      right: 12px;
      background: none;
      border: none;
      font-size: 24px;
      color: #aaa;
      cursor: pointer;
    }

    .modal-close:hover {
      color: #003366;
    }
  </style>
</head>
<body>
<!-- 헤더 -->
<header>
  <a href="/index.jsp" style="display: flex; align-items: center; gap: 16px; text-decoration: none;">
    <img src="logo.png" alt="Plan It 로고" />
    <h1 style="color:#003366; margin: 0; font-family: 'Pretendard Variable', sans-serif;">Plan It</h1>
  </a>

  <%
    String userName = (String) session.getAttribute("userName");
  %>
  <nav>
    <% if (userName == null) { %>
      <a href="#" onclick="openLoginModal()">로그인</a>
    <% } else { %>
      <span style="color: #555;">👋 <%= userName %>님</span>
      <a href="/logout.jsp">로그아웃</a>
      <a href="/profile.jsp">내 정보</a>
    <% } %>
    <a href="/board.jsp">게시판</a>
    <a href="/my_plans.jsp">내 여행</a>
  </nav>
</header>

<!-- 회원가입 폼 -->
<div class="container">
  <h2>회원가입</h2>
  <form method="post" action="/signup-process.jsp" onsubmit="return validateForm()">
    <input type="text" name="name" placeholder="이름" required>

    <div class="id-check-group">
      <input type="text" name="username" id="username" placeholder="아이디" required>
      <button type="button" onclick="checkUsername()">중복확인</button>
    </div>
    <p id="idCheckResult"></p>

    <div class="password-wrapper">
      <input type="password" name="password" id="passwordInput" placeholder="비밀번호" required>
      <button type="button" class="toggle-password">👁</button>
    </div>

    <input type="tel" name="phone" placeholder="전화번호 (숫자만)" required pattern="\d{10,11}">

    <button type="submit">가입하기</button>
  </form>

  <a class="back-link" href="#" onclick="openLoginModal()">이미 계정이 있으신가요? 로그인</a>
</div>

<!-- 로그인 모달 -->
<div id="loginModal" class="modal hidden">
  <div class="modal-content">
    <button class="modal-close" onclick="closeLoginModal()">&times;</button>
    <h2>로그인</h2>
    <form action="login-process.jsp" method="post">
      <input type="text" name="username" placeholder="아이디" required />
      <div class="password-wrapper">
        <input type="password" name="password" id="loginPassword" placeholder="비밀번호" required />
        <button type="button" class="toggle-password">👁</button>
      </div>
      <button type="submit" style="width: 100%; margin-top: 12px; background: #003366; color: #fff; padding: 12px; border: none; border-radius: 8px; font-weight: bold;">로그인</button>
    </form>
  </div>
</div>

<script>
  let isUsernameChecked = false;

  const toggleBtns = document.querySelectorAll('.toggle-password');
  toggleBtns.forEach(btn => {
    btn.addEventListener('click', () => {
      const input = btn.previousElementSibling;
      const type = input.getAttribute('type') === 'password' ? 'text' : 'password';
      input.setAttribute('type', type);
      btn.textContent = type === 'password' ? '👁' : '🙈';
    });
  });

  function checkUsername() {
    const username = document.getElementById('username').value.trim();
    const resultP = document.getElementById('idCheckResult');
    if (!username) {
      resultP.textContent = "아이디를 입력해주세요.";
      resultP.style.color = "red";
      isUsernameChecked = false;
      return;
    }
    fetch("/check-username.jsp?username=" + encodeURIComponent(username))
      .then(res => res.text())
      .then(data => {
        if (data.trim() === "available") {
          resultP.textContent = "사용 가능한 아이디입니다.";
          resultP.style.color = "green";
          isUsernameChecked = true;
        } else {
          resultP.textContent = "이미 사용 중인 아이디입니다.";
          resultP.style.color = "red";
          isUsernameChecked = false;
        }
      })
      .catch(() => {
        resultP.textContent = "서버 오류. 다시 시도해주세요.";
        resultP.style.color = "red";
        isUsernameChecked = false;
      });
  }

  function validateForm() {
    if (!isUsernameChecked) {
      alert("아이디 중복확인을 진행해주세요.");
      return false;
    }
    const resultText = document.getElementById('idCheckResult').textContent;
    if (resultText.includes("이미 사용 중인 아이디")) {
      alert("이미 사용 중인 아이디입니다. 다른 아이디를 입력해주세요.");
      return false;
    }
    return true;
  }

  function openLoginModal() {
    document.getElementById('loginModal').classList.remove('hidden');
    document.body.classList.add('blurred');
  }

  function closeLoginModal() {
    document.getElementById('loginModal').classList.add('hidden');
    document.body.classList.remove('blurred');
  }
</script>

</body>
</html>
