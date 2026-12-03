<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8" />
  <title>Plan It | 함께 나누는 여행</title>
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
  
    .hero {
      position: relative;
      background: url('wallpaper.jpg') no-repeat center center/cover;
      height: 520px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
    }
  
    .hero-overlay {
      background: rgba(0, 0, 0, 0.45);
      width: 100%;
      height: 100%;
      display: flex;
      justify-content: flex-start;
      align-items: flex-end;
      padding: 40px;
      box-sizing: border-box;
    }
  
    .hero-content {
      max-width: none;
    }
  
    .hero-content h1 {
      font-size: 42px;
      margin-bottom: 20px;
      color: #fff;
    }
  
    .hero-content p {
      font-size: 18px;
      margin-bottom: 30px;
      color: #f2f2f2;
    }
  
    .hero-content a {
      background: #ffffff;
      color: #003366;
      padding: 14px 32px;
      font-size: 18px;
      font-weight: bold;
      border-radius: 8px;
      text-decoration: none;
    }
  
    .hero-content a:hover {
      background: #ddd;
    }
  
    #startTripBtn {
      display: inline-block;
      background: #003366;
      color: #fff;
      padding: 22px 52px;
      font-size: 22px;
      font-weight: 700;
      border-radius: 12px;
      text-decoration: none;
      transition: all 0.25s ease;
      transform: scale(1);
    }
  
    #startTripBtn:hover {
      background: #001f4d;
      transform: scale(1.12);
    }
  
    .features {
      padding: 60px 20px;
      max-width: 1000px;
      margin: auto;
      background-color: #ffffff;
      text-align: center;
    }
  
    .features h2 {
      font-size: 32px;
      margin-bottom: 80px;
      color: #003366;
    }
  
    .feature-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 40px;
      margin-bottom: 60px;
      flex-wrap: wrap;
    }
  
    .feature-row.reverse {
      flex-direction: row-reverse;
    }
  
    .feature-text {
      flex: 1;
      min-width: 280px;
      text-align: left;
    }
  
    .feature-image {
      flex: 1;
      text-align: center;
    }
  
    .feature-image img {
      max-width: 100%;
      height: auto;
      border-radius: 8px;
    }
  
    .cta {
      background: #003366;
      color: white;
      padding: 60px 20px;
      text-align: center;
    }
  
    .cta h2 {
      font-size: 28px;
      margin-bottom: 20px;
    }
  
    .faq {
      padding: 60px 20px;
      max-width: 900px;
      margin: auto;
    }
  
    .faq h2 {
      font-size: 28px;
      margin-bottom: 30px;
      color: #003366;
    }
  
    .faq details {
      margin-bottom: 16px;
    }
  
    .faq summary {
      cursor: pointer;
      font-weight: bold;
    }
  
    /* 로그인 모달 */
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
      padding: 40px 30px 30px;
      border-radius: 12px;
      width: 320px;
      text-align: center;
      position: relative;
      box-shadow: 0 0 10px rgba(0,0,0,0.3);
    }
  
    .modal-content h2 {
      margin-bottom: 20px;
      color: #003366;
      font-family: 'Pretendard Variable', sans-serif;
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
  
    .password-wrapper {
      position: relative;
    }
  
    .password-wrapper input {
      width: 100%;
      padding: 12px;
      padding-right: 40px;
      margin-bottom: 12px;
      border-radius: 8px;
      border: 1px solid #ccc;
      box-sizing: border-box;
    }
  
    .toggle-password {
      position: absolute;
      top: 50%;
      right: 10px;
      transform: translateY(-50%);
      background: transparent;
      border: none;
      outline: none;
      font-size: 16px;
      cursor: pointer;
      color: #999;
      padding: 0;
    }
  
    .toggle-password:hover {
      color: #003366;
    }
  
    .remember {
      display: flex;
      align-items: center;
      justify-content: flex-start;
      gap: 6px;
      margin-bottom: 10px;
      font-size: 14px;
      color: #333;
    }
  
    .remember input[type="checkbox"] {
      width: 16px;
      height: 16px;
      accent-color: #003366;
      cursor: pointer;
    }
  
    form input, form textarea {
      width: 100%;
      padding: 12px;
      margin-bottom: 16px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 14px;
      box-sizing: border-box;
    }
  
    form button {
      padding: 14px 28px;
      background: #003366;
      color: white;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: background 0.3s ease;
    }
  
    form button:hover {
      background: #001f4d;
    }
  
    .action-btn-group {
      display: flex;
      justify-content: space-between;
      gap: 10px;
      margin-top: 12px;
    }
  
    .action-btn {
      background: #003366;
      color: white;
      border: none;
      border-radius: 8px;
      padding: 10px 0;
      font-size: 14px;
      font-weight: bold;
      cursor: pointer;
      display: inline-block;
      width: 50%;
      text-align: center;
    }
  
    .action-btn:hover {
      background: #001f4d;
    }
  </style>  
</head>
<body>

<!-- 헤더 -->
<header>
  <a href="/index.jsp" style="display: flex; align-items: center; gap: 16px; text-decoration: none;">
    <img src="logo.png" alt="Plan It 로고" />
    <h1 style="color:#003366; margin: 0;">Plan It</h1>
  </a>  

  <%
    String userName = (String) session.getAttribute("userName");
  %>
  <nav>
    <% if (userName == null) { %>
      <a href="#" id="navLoginBtn">로그인</a>
    <% } else { %>
      <span style="color: #555;">👋 <%= userName %>님</span>
      <a href="/logout.jsp">로그아웃</a>
      <a href="/profile.jsp">내 정보</a>
    <% } %>
    <a href="/board.jsp">게시판</a>
    <a href="/my_plans.jsp" id="myPlansBtn">내 여행</a>
  </nav>
</header>

<!-- Hero Section -->
<section class="hero">
  <div class="hero-overlay">
    <div class="hero-content">
      <h1>여행을 함께 나누고 기억을 만드세요</h1>
      <p>나만의 여행을 계획하고 공유해보세요. 플랜잇이 함께합니다.</p>
      <a id="startTripBtn" href="#">여행 시작하기</a>
    </div>
  </div>
</section>

<!-- 기능 소개 -->
<section class="features">
  <h2>Plan It에서는 이런 걸 할 수 있어요</h2>

  <div class="feature-row">
    <div class="feature-text">
      <h3>📍 여행 일정 계획</h3>
      <p>지도를 기반으로 장소를 검색하고 내 여행 일정을 자유롭게 구성하세요.</p>
    </div>
    <div class="feature-image">
      <img src="intro1.png" alt="여행 일정 계획 이미지" />
    </div>
  </div>

  <div class="feature-row reverse">
    <div class="feature-text">
      <h3>🧑‍🤝‍🧑 커뮤니티 공유</h3>
      <p>다른 사람들과 당신의 여행을 공유하고, 다양한 여행 경험을 나누세요.</p>
    </div>
  </div>

  <div class="feature-row">
    <div class="feature-text">
      <h3>📝 여행 피드백</h3>
      <p>다른 사람의 일정을 참고하거나 내 여행에 의견을 받을 수 있어요.</p>
    </div>
  </div>
</section>

<!-- 커뮤니티 CTA -->
<section class="cta">
  <h2>혼자 계획하지 마세요. 여행은 함께할 때 더 즐겁습니다.</h2>
  <p>지금 바로 플렌잇에서 여행을 나누어보세요!</p>
</section>

<!-- FAQ -->
<section class="faq">
  <h2>자주 묻는 질문</h2>
  <details>
    <summary>계정을 꼭 만들어야 하나요?</summary>
    <p>계정 없이도 일부 기능은 사용 가능하지만, 일정 저장/공유는 로그인 후 가능합니다.</p>
  </details>
  <details>
    <summary>내 여행을 어떻게 공유하나요?</summary>
    <p>게시글 작성 시 자신이 공유할 일정을 선택하면 공유가 가능합니다.</p>
  </details>
  <details>
    <summary>다른 사람의 일정을 참고할 수 있나요?</summary>
    <p>네! 게시판에서 다양한 사용자들의 여행 계획을 열람하고 자신의 계정으로 옮겨올 수 있습니다다.</p>
  </details>
</section>

<!-- 로그인 모달 -->
<div id="loginModal" class="modal hidden">
  <div class="modal-content">
    <button class="modal-close">&times;</button>
    <h2>로그인</h2>
    <form action="login-process.jsp" method="post">
      <input type="text" name="username" placeholder="아이디" required />
      <div class="password-wrapper">
        <input type="password" name="password" id="passwordInput" placeholder="비밀번호" required />
        <button type="button" class="toggle-password">👁</button>
      </div>
      <div class="remember">
        <input type="checkbox" id="autoLogin" />
        <label for="autoLogin">자동 로그인</label>
      </div>
      <div class="action-btn-group">
        <button type="submit" class="action-btn">로그인</button>
        <a href="signup.jsp" class="action-btn">회원가입</a>
      </div>
    </form>
  </div>
</div>

<!-- JS -->
<script>
  const loginBtn = document.getElementById('startTripBtn');
  const navLoginBtn = document.getElementById('navLoginBtn');
  const modal = document.getElementById('loginModal');
  const closeBtn = modal.querySelector('.modal-close');
  const toggleBtn = modal.querySelector('.toggle-password');
  const passwordInput = document.getElementById('passwordInput');
  const myPlansBtn = document.getElementById('myPlansBtn');

  const isLoggedIn = '<%= (userName != null) ? "true" : "false" %>';

  loginBtn?.addEventListener('click', (e) => {
    e.preventDefault();
    if (isLoggedIn === 'true') {
      window.location.href = 'plan.jsp';
    } else {
      modal.classList.remove('hidden');
      document.body.classList.add('blurred');
    }
  });

  navLoginBtn?.addEventListener('click', (e) => {
    e.preventDefault();
    modal.classList.remove('hidden');
    document.body.classList.add('blurred');
  });

  myPlansBtn?.addEventListener('click', (e) => {
    if (isLoggedIn !== 'true') {
      e.preventDefault();
      modal.classList.remove('hidden');
      document.body.classList.add('blurred');
    }
  });

  closeBtn?.addEventListener('click', () => {
    modal.classList.add('hidden');
    document.body.classList.remove('blurred');
  });

  toggleBtn?.addEventListener('click', () => {
    const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
    passwordInput.setAttribute('type', type);
    toggleBtn.textContent = type === 'password' ? '👁' : '🙈';
  });
</script>
</body>
</html>
