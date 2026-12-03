<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String username = (String) session.getAttribute("username");
String userName = (String) session.getAttribute("userName");
if (username == null || userName == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>내 여행 일정</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- ✅ 글꼴 로딩 -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&display=swap" rel="stylesheet">

  <!-- ✅ 스타일 -->
  <style>
    body {
      margin: 0;
      background: #ffffff;
      color: #333;
      font-family: 'Pretendard Variable', sans-serif;
    }

    /* ✅ 헤더 관련 덮어쓰기 */
    header, nav, nav a, nav span {
      font-family: 'Pretendard Variable', sans-serif !important;
    }

    header h1 {
      font-family: 'Playfair Display', serif !important;
      font-size: 28px !important;
      color: #003366 !important;
      margin: 0 !important;
    }

    nav {
      display: flex;
      align-items: center;
      gap: 20px;
    }

    nav a {
      text-decoration: none;
      color: #000;
      font-weight: bold;
      font-size: 15px;
      position: relative;
      transition: all 0.3s ease;
    }

    nav a:hover {
      color: #003366;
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

    /* ✅ 본문 제목 */
    h1 {
      font-family: 'Playfair Display', serif;
      font-size: 30px;
      color: #003366;
      padding: 40px 20px 20px;
      margin: 0 auto;
      text-align: center;
      border-bottom: 1px solid #ddd;
      max-width: 900px;
    }

    /* ✅ 일정 목록 컨테이너 */
    #plan-list {
      max-width: 900px;
      margin: 30px auto;
      padding: 0 20px;
    }

    /* ✅ 카드형 일정 아이템 */
    .plan-item {
      background: #f8f8f8;
      border: 1px solid #ccc;
      padding: 24px;
      border-radius: 10px;
      margin-bottom: 20px;
      cursor: pointer;
      transition: box-shadow 0.3s ease;
      position: relative;
    }

    .plan-item:hover {
      box-shadow: 0 4px 16px rgba(0,0,0,0.08);
    }

    .plan-item h2 {
      color: #003366;
      margin-top: 0;
      margin-bottom: 8px;
      font-size: 22px;
    }

    .plan-item small {
      color: #666;
    }

    .place-box {
      background: #ffffff;
      border-top: 1px dashed #ccc;
      margin-top: 12px;
      padding: 12px;
    }

    ul {
      padding-left: 20px;
    }

    li {
      margin-bottom: 4px;
    }

    .btn-delete {
      position: absolute;
      top: 16px;
      right: 16px;
      padding: 6px 12px;
      background: #003366;
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 13px;
      cursor: pointer;
    }

    .btn-delete:hover {
      background: #001f4d;
    }

    .btn-edit {
      position: absolute;
      top: 16px;
      right: 100px;
      padding: 6px 12px;
      background: #777;
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 13px;
      cursor: pointer;
      text-decoration: none;
    }

    .btn-edit:hover {
      background: #555;
    }
  </style>
</head>
<body>

<!-- ✅ 공통 헤더 포함 -->
<jsp:include page="header.jsp" />

<h1>내 여행 일정</h1>
<div id="plan-list">불러오는 중...</div>

<!-- ✅ JS -->
<script>
window.onload = () => {
  fetch("my_trips.jsp")
    .then(res => {
      if (!res.ok) {
        if (res.status === 401) throw new Error("로그인이 필요합니다.");
        else throw new Error("일정을 불러오는 데 실패했습니다.");
      }
      return res.json();
    })
    .then(response => {
      const plans = response.schedules;
      const list = document.getElementById("plan-list");
      list.innerHTML = "";

      if (!plans || plans.length === 0) {
        list.innerHTML = "<p>저장된 일정이 없습니다.</p>";
        return;
      }

      plans.forEach(p => {
        const scheduleName = p.name || "(이름 없음)";
        const div = document.createElement("div");
        div.className = "plan-item";

        div.innerHTML =
          "<h2>" + scheduleName + "</h2>" +
          "<p>" + p.start_date + " ~ " + p.end_date + "</p>" +
          "<small>태그: " + p.tags + "</small><br>" +
          "<button class='btn-delete' onclick='deleteSchedule(" + p.id + ", this)'>🗑 삭제</button>" +
          "<a href='plan.jsp?scheduleId=" + p.id + "' class='btn-edit'>✏️ 수정</a>";

        const placeContainer = document.createElement("div");
        placeContainer.className = "place-box";
        placeContainer.innerHTML = "<em>클릭하면 장소를 표시합니다.</em>";
        placeContainer.style.display = "none";

        div.onclick = e => {
          if (e.target.classList.contains("btn-delete")) return;
          placeContainer.style.display = placeContainer.style.display === "none" ? "block" : "none";
          if (placeContainer.style.display === "block") {
            loadPlaces(p.id, placeContainer, scheduleName);
          }
        };

        div.appendChild(placeContainer);
        list.appendChild(div);
      });
    })
    .catch(err => {
      document.getElementById("plan-list").innerHTML = "<p style='color:red;'>" + err.message + "</p>";
    });
};

function loadPlaces(scheduleId, container, scheduleName) {
  container.innerHTML = "<p>장소를 불러오는 중...</p>";

  fetch("get_places.jsp?scheduleId=" + scheduleId)
    .then(res => res.json())
    .then(data => {
      if (!data || !data.length) {
        container.innerHTML = "<p><strong>" + scheduleName + "</strong> 일정에 등록된 장소가 없습니다.</p>";
        return;
      }

      const grouped = {};
      data.forEach(p => {
        const key = "Day " + p.day;
        if (!grouped[key]) grouped[key] = [];
        grouped[key].push(p);
      });

      let html = "<h4>" + scheduleName + "에 등록된 장소 목록</h4>";

      for (const day in grouped) {
        html += "<h5>" + day + "</h5><ul>";

        grouped[day].forEach(p => {
          const name = String(p.place_name || "없음");
          const address = p.place_address ? " (" + String(p.place_address) + ")" : "";
          const memo = p.place_memo ? " - " + String(p.place_memo) : "";

          html += "<li>이름: \"" + name + "\", 주소: \"" + address + "\", 메모: \"" + memo + "\"</li>";
        });

        html += "</ul>";
      }

      container.innerHTML = html;
    })
    .catch(err => {
      container.innerHTML = "<p style='color:red;'>장소를 불러오는 중 오류 발생: " + err.message + "</p>";
    });
}

function deleteSchedule(scheduleId, btn) {
  if (!confirm("정말 이 일정을 삭제하시겠습니까?")) return;

  fetch("delete_schedule.jsp?scheduleId=" + scheduleId)
    .then(res => {
      if (!res.ok) throw new Error("삭제 실패");
      const item = btn.closest(".plan-item");
      if (item) item.remove();
    })
    .catch(err => {
      alert("삭제 중 오류 발생: " + err.message);
    });
}
</script>
</body>
</html>
