<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>여행 일정 공유 게시판</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      padding: 20px;
      max-width: 800px;
      margin: auto;
      background-color: #f7f7f7;
    }
    h1 {
      text-align: center;
    }
    .form-group {
      margin-bottom: 15px;
    }
    label {
      font-weight: bold;
    }
    input, textarea {
      width: 100%;
      padding: 8px;
      margin-top: 5px;
    }
    button {
      padding: 10px 20px;
      background-color: #007bff;
      color: white;
      border: none;
      cursor: pointer;
      margin-top: 10px;
    }
    .button-secondary {
      background-color: #28a745;
    }
    .post {
      background: white;
      border: 1px solid #ddd;
      padding: 15px;
      margin-top: 20px;
      border-radius: 5px;
    }
  </style>
</head>
<body>
  <h1>여행 일정 공유 게시판</h1>

  <div>
    <button class="button-secondary" onclick="loadPlansFromDB()">📅 일정 불러오기</button>
  </div>

  <div style="margin-top: 20px;">
    <div class="form-group">
      <label for="title">제목</label>
      <input type="text" id="title" />
    </div>

    <div class="form-group">
      <label for="author">작성자</label>
      <input type="text" id="author" />
    </div>

    <div class="form-group">
      <label for="date">여행 날짜</label>
      <input type="date" id="date" />
    </div>

    <div class="form-group">
      <label for="content">여행 일정 내용</label>
      <textarea id="content" rows="5"></textarea>
    </div>

    <button onclick="addPost()">게시하기</button>
  </div>

  <hr />

  <div id="postList"></div>

  <script>
    function addPost() {
      const title = document.getElementById("title").value;
      const author = document.getElementById("author").value;
      const date = document.getElementById("date").value;
      const content = document.getElementById("content").value;

      if (!title || !author || !date || !content) {
        alert("모든 항목을 입력해주세요!");
        return;
      }

      const postList = document.getElementById("postList");
      const post = document.createElement("div");
      post.className = "post";

      post.innerHTML = `
        <h3>${title}</h3>
        <p><strong>작성자:</strong> ${author}</p>
        <p><strong>여행 날짜:</strong> ${date}</p>
        <p>${content}</p>
      `;

      postList.prepend(post);

      document.getElementById("title").value = "";
      document.getElementById("author").value = "";
      document.getElementById("date").value = "";
      document.getElementById("content").value = "";
    }

    function loadPlansFromDB() {
      alert("DB에서 여행 일정을 불러오는 기능은 추후 구현 예정입니다.");
    }
  </script>
</body>
</html>
