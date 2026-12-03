<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>게시글 상세보기 | Plan It</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Noto+Sans+KR&display=swap" rel="stylesheet">
  <style>
    body {
      margin: 0;
      font-family: 'Noto Sans KR', sans-serif;
      background: #fef6ec;
      color: #333;
    }

    header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 20px 40px;
      background: #fff5e0;
      border-bottom: 1px solid #ddd;
    }

    header img {
      height: 60px;
    }

    nav a {
      margin-left: 20px;
      text-decoration: none;
      color: #e67628;
      font-weight: bold;
      font-size: 16px;
    }

    .container {
      max-width: 900px;
      margin: 40px auto;
      background: white;
      padding: 40px;
      border-radius: 16px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    .post-title {
      font-size: 32px;
      font-family: 'Playfair Display', serif;
      color: #e67628;
      margin-bottom: 16px;
    }

    .post-meta {
      color: #777;
      font-size: 14px;
      margin-bottom: 30px;
    }

    .post-content {
      font-size: 16px;
      line-height: 1.8;
    }

    .back-btn {
      display: inline-block;
      margin-top: 40px;
      padding: 12px 24px;
      background: #e67628;
      color: white;
      border-radius: 8px;
      text-decoration: none;
    }

    .back-btn:hover {
      background: #c45a10;
    }
  </style>
</head>
<body>

<!-- 헤더 -->
<header>
  <div style="display: flex; align-items: center; gap: 16px;">
    <img src="http://localhost:8080/TravelPlanner/logo.webp" alt="Plan It 로고" />
    <h1 style="font-family:'Playfair Display', serif; color:#e67628;">Plan It</h1>
  </div>
  <nav>
    <a href="/login.jsp">로그인</a>
    <a href="/board.jsp">게시판</a>
    <a href="/my-trips.jsp">내 여행</a>
  </nav>
</header>

<!-- 본문 -->
<div class="container">
  <div class="post-title">제주도 3박 4일 일정 공유해요!</div>
  <div class="post-meta">by 여행좋아 | 2025-04-08 | #제주 #가족여행</div>

  <div class="post-content">
    안녕하세요!<br><br>
    이번에 가족들과 제주도로 3박 4일 여행을 다녀왔어요. 렌트카를 이용해서 동쪽부터 서쪽까지 돌았고,
    <br><br>
    🗓 <strong>1일차:</strong> 공항 도착 → 함덕해수욕장 → 성산일출봉<br>
    🗓 <strong>2일차:</strong> 섭지코지 → 우도 → 카페거리<br>
    🗓 <strong>3일차:</strong> 협재 해변 → 오설록 티 뮤지엄 → 중문단지<br>
    🗓 <strong>4일차:</strong> 기념품 쇼핑 후 귀가<br><br>

    📍 맛집 리스트랑 구글 맵 경로도 공유할게요! 댓글 남겨주시면 자료 보내드릴게요 😊
  </div>

  <a href="/board.jsp" class="back-btn">← 게시판으로 돌아가기</a>
</div>

</body>
</html>
