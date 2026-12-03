<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Plan It | 여행 플래너</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />
  <link rel="stylesheet" href="https://unpkg.com/intro.js/minified/introjs.min.css">

  <style>
    * { box-sizing: border-box; }
    html, body {
      margin: 0;
      padding: 0;
      height: 100%;
      font-family: 'Pretendard Variable', sans-serif;
      background-color: #ffffff;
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

    h2 { font-size: 24px; color: #003366; margin-bottom: 20px; }
    h3 { color: #003366; margin-bottom: 12px; }

    input[type=text], input[type=number], input[type=date], select {
      width: 100%;
      padding: 12px;
      font-size: 15px;
      border: 1px solid #ccc;
      border-radius: 8px;
      margin-bottom: 12px;
    }

    button {
      padding: 12px 20px;
      font-size: 15px;
      background: #003366;
      color: #fff;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: background 0.3s ease;
    }
    button:hover {
      background: #001f4d;
    }

    .small-btn, .small-add-btn {
      font-size: 12px;
      padding: 6px 12px;
      background: #003366;
      color: #fff;
      border-radius: 6px;
      border: none;
      cursor: pointer;
    }
    .small-btn:hover, .small-add-btn:hover {
      background: #001f4d;
    }

    .tag-btn {
      padding: 6px 12px;
      margin: 4px 4px 0 0;
      background: #eee;
      border: none;
      border-radius: 20px;
      cursor: pointer;
      font-size: 13px;
    }
    .tag-btn.active {
      background: #003366;
      color: #fff;
    }

    #top-container {
      display: flex;
      height: calc(100vh - 80px);
    }

    #schedule-container {
      flex: 2;
      padding: 20px;
      background: #fafafa;
      overflow-y: auto;
      border-right: 1px solid #eee;
    }
    #map-container {
      flex: 5;
    }
    #map {
      width: 100%;
      height: 100%;
    }
    #search-container {
      flex: 3;
      padding: 20px;
      background: #f4f8ff;
      overflow-y: auto;
    }

    .introjs-dont-show {
      margin-top: 12px;
      font-size: 13px;
      text-align: left;
    }
    #intro-optout-container {
  position: fixed;
  bottom: 32px;
  right: 32px;
  background: #fff;
  border: 1px solid #ccc;
  padding: 10px 16px;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  z-index: 10000;
  font-size: 14px;
  display: none;
}
#intro-optout-container label {
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
}
#intro-optout-container input[type="checkbox"] {
  transform: scale(1.2);
}
.introjs-skipbutton {
  font-family: 'Pretendard Variable', sans-serif !important;
  font-size: 14px !important;
  line-height: 1.5 !important;
  text-align: right;
  right: 16px !important;
  top: 12px !important;
  position: absolute !important;
  z-index: 10001;
}
.introjs-tooltip {
  font-family: 'Pretendard Variable', sans-serif !important;
  word-break: keep-all;
  white-space: normal;
}
  </style>
</head>
<body>

<!-- ✅ 헤더 시작 -->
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
      <a href="login.jsp">로그인</a>
    <% } else { %>
      <span style="color: #555;">👋 <%= userName %>님</span>
      <a href="/logout.jsp">로그아웃</a>
      <a href="/profile.jsp">내 정보</a>
    <% } %>
    <a href="/board.jsp">게시판</a>
    <a href="/my_plans.jsp">내 여행</a>
  </nav>
</header>
<!-- ✅ 헤더 끝 -->
<!-- ✅ 본문 시작 -->
<div id="top-container">
  <!-- ✅ 일정 영역 -->
  <div id="schedule-container" data-intro="이곳에서 여행 일정을 생성하고 날짜를 설정할 수 있어요!" data-step="1">
    <h2>일정 계획하기</h2>
    <div id="load-existing-schedule">
      <h3 style="color:#333; font-size: 18px;">기존 일정 불러오기</h3>
      <select id="existing-schedules" onchange="loadSelectedSchedule()">
        <option value="">불러올 일정을 선택하세요</option>
      </select>
    </div>
    <div id="schedule-setup" style="margin-top: 20px;">
      <label>일정 이름</label>
      <input type="text" id="schedule-name" placeholder="예: 유럽여행">
      <label>시작일</label>
      <input type="date" id="start-date">
      <label>종료일</label>
      <input type="date" id="end-date">
      <label>태그 선택</label>
      <div id="tag-buttons" data-intro="여행의 분위기나 목적에 맞는 태그를 선택해보세요!" data-step="2">
        <button type="button" class="tag-btn" data-tag="#혼자여행">#혼자여행</button>
        <button type="button" class="tag-btn" data-tag="#동성친구와">#동성친구와</button>
        <button type="button" class="tag-btn" data-tag="#커플여행">#커플여행</button>
        <button type="button" class="tag-btn" data-tag="#가족여행">#가족여행</button>
      </div>
      <input type="text" id="custom-tag" placeholder="태그 입력 (예: #맛집투어)">
      <button type="button" class="small-add-btn" onclick="addCustomTag()">+ 태그 추가</button>
      <div id="selected-tags" style="margin-top:10px;"></div>
      <div style="margin-top: 16px;">
        <button onclick="createSchedule()">일정 생성</button>
      </div>
    </div>
    <div id="daily-schedule" style="margin-top:30px;">
      <p style="color:#999;">일정을 생성하거나 불러와주세요.</p>
    </div>
  </div>

  <!-- ✅ 지도 영역 -->
  <div id="map-container">
    <div id="map" data-intro="검색된 장소들이 이 지도에 표시됩니다!" data-step="4"></div>
  </div>

  <!-- ✅ 장소 검색 영역 -->
  <div id="search-container" data-intro="이곳에서 식당, 숙소, 관광지 등을 검색해보세요!" data-step="3">
    <h2>장소 검색</h2>
    <input id="autocomplete-input" placeholder="검색할 장소 입력">

    <div id="filters">
      <label><input type="checkbox" value="restaurant" checked> 식당</label>
      <label><input type="checkbox" value="lodging"> 숙소</label>
      <label><input type="checkbox" value="tourist_attraction"> 관광지</label>
      <label><input type="checkbox" value="hospital"> 병원</label>
    </div>

    <label>반경 (km)</label>
    <input id="radius-input" type="number" value="1" min="0.1" step="0.1">

    <label>최소 평점</label>
    <input id="min-rating-input" type="number" value="4" min="0" step="0.1">

    <label>최소 리뷰 수</label>
    <input id="min-reviews-input" type="number" value="1" min="0" step="1">

    <button onclick="searchPlace()">검색</button>

    <div id="results-container">
      <div id="tabs">
        <button class="tab-button active" data-type="restaurant">식당</button>
        <button class="tab-button" data-type="lodging">숙소</button>
        <button class="tab-button" data-type="tourist_attraction">관광지</button>
        <button class="tab-button" data-type="hospital">병원</button>
      </div>
      <div id="results-content" data-intro="장소 검색 결과가 이곳에 표시됩니다. '+ 일정' 버튼으로 일정에 추가할 수 있어요!" data-step="5">
        <p style="color:#999;">검색 결과가 없습니다.</p>
      </div>
    </div>
  </div>
</div> <!-- top-container 종료 -->
<script>
  let map, service, autocomplete, autoSvc, markers = [];
  const resultsByType = {
    restaurant: [], lodging: [], tourist_attraction: [], hospital: []
  };
  let currentTab = 'restaurant';
  let schedule = {};
  let currentDay = "";
  let openedMemoIndex = null;
  let selectedTags = [];

  function initMap() {
    map = new google.maps.Map(document.getElementById("map"), {
      center: { lat: 37.5665, lng: 126.9780 },
      zoom: 13
    });
    service = new google.maps.places.PlacesService(map);
    autoSvc = new google.maps.places.AutocompleteService();
    autocomplete = new google.maps.places.Autocomplete(document.getElementById("autocomplete-input"));
    autocomplete.bindTo("bounds", map);

    document.querySelectorAll(".tab-button").forEach(btn => {
      btn.onclick = () => {
        document.querySelector(".tab-button.active").classList.remove("active");
        btn.classList.add("active");
        currentTab = btn.dataset.type;
        renderResults();
      };
    });

    document.getElementById("autocomplete-input").addEventListener("keydown", function(event) {
      if (event.key === "Enter") {
        event.preventDefault();
        searchPlace();
      }
    });

    document.querySelectorAll(".tag-btn").forEach(btn => {
      btn.onclick = () => {
        const tag = btn.dataset.tag;
        if (selectedTags.includes(tag)) {
          selectedTags = selectedTags.filter(t => t !== tag);
          btn.classList.remove("active");
        } else {
          selectedTags.push(tag);
          btn.classList.add("active");
        }
        renderSelectedTags();
      };
    });
  }

  function addCustomTag() {
    const input = document.getElementById("custom-tag").value.trim();
    if (input && !selectedTags.includes(input)) {
      selectedTags.push(input);
      renderSelectedTags();
    }
    document.getElementById("custom-tag").value = "";
  }

  function renderSelectedTags() {
    document.getElementById("selected-tags").innerText =
      "선택된 태그: " + selectedTags.join(" ");
  }

  function clearMarkers() {
    markers.forEach(m => m.setMap(null));
    markers = [];
  }

  function searchPlace() {
    const q = document.getElementById("autocomplete-input").value.trim();
    if (!q) return alert("검색어를 입력하세요.");

    autoSvc.getPlacePredictions({ input: q }, (preds, status) => {
      if (status === "OK" && preds.length) {
        service.getDetails(
          { placeId: preds[0].place_id, fields: ["geometry", "name"] },
          moveTo
        );
      } else {
        alert("검색 결과 없음");
      }
    });
  }

  function moveTo(place) {
    clearMarkers();
    const loc = place.geometry.location;
    map.panTo(loc);
    map.setZoom(15);
    new google.maps.Marker({ map, position: loc, title: place.name });
    searchNearby(loc);
  }

  function searchNearby(loc) {
    Object.keys(resultsByType).forEach(k => (resultsByType[k] = []));
    clearMarkers();
    const types = Array.from(
      document.querySelectorAll("#filters input:checked")
    ).map(i => i.value);
    const radius = parseFloat(document.getElementById("radius-input").value) * 1000;
    const minRating = parseFloat(document.getElementById("min-rating-input").value);
    const minReviews = parseInt(document.getElementById("min-reviews-input").value);

    types.forEach(type => {
      service.nearbySearch({ location: loc, radius, type }, (places, status) => {
        if (status === "OK") {
          places.forEach(p => {
            if ((p.rating || 0) >= minRating && (p.user_ratings_total || 0) >= minReviews) {
              resultsByType[type].push(p);
              markers.push(
                new google.maps.Marker({
                  map,
                  position: p.geometry.location,
                  title: p.name
                })
              );
            }
          });
          renderResults();
        }
      });
    });
  }

  function renderResults() {
    const c = document.getElementById("results-content");
    c.innerHTML = "";
    const list = resultsByType[currentTab];
    if (!list.length) return (c.innerHTML = "<p>검색 결과가 없습니다.</p>");

    list.forEach(p => {
      const div = document.createElement("div");
      div.className = "place-item";
      const encodedName = encodeURIComponent(p.name);
      div.innerHTML = `
        <div style="display: flex; justify-content: space-between; align-items: center;">
          <div>
            <strong>
              <a href="https://www.google.com/maps/search/?api=1&query=${encodedName}" 
                 target="_blank" 
                 style="color: #1e73be; text-decoration: none;">
                 ${p.name}
              </a>
            </strong><br>
            <small>평점: ${(p.rating || 0).toFixed(1)}</small><br>
            <small>${p.vicinity || "주소 없음"}</small>
          </div>
          <button class="small-btn" onclick="addToSchedule('${p.name}', '${p.vicinity || ""}')">+ 일정</button>
        </div>
      `;
      c.appendChild(div);
    });
  }
</script>
<script>
  function createSchedule() {
    const scheduleName = document.getElementById("schedule-name").value.trim();
    const startDate = document.getElementById("start-date").value;
    const endDate = document.getElementById("end-date").value;

    if (!scheduleName || !startDate || !endDate || startDate > endDate) {
      alert("일정 이름과 올바른 날짜를 입력해주세요.");
      return;
    }

    if (selectedTags.length === 0) {
      alert("최소 1개 이상의 태그를 선택하세요.");
      return;
    }

    fetch("create_schedule.jsp", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        name: scheduleName,
        start_date: startDate,
        end_date: endDate,
        tags: selectedTags.join(",")
      })
    })
      .then(res => res.text())
      .then(scheduleId => {
        if (!scheduleId || isNaN(scheduleId)) {
          alert("일정 저장 실패: " + scheduleId);
          return;
        }
        alert("✅ 일정이 생성되었습니다. 이제 장소를 추가해주세요.");
        showPlaceInputUI(scheduleId);
      });
  }

  function showPlaceInputUI(scheduleId) {
    document.getElementById("schedule-setup").style.display = "none";
    const container = document.getElementById("daily-schedule");

    const startDate = new Date(document.getElementById("start-date").value);
    const endDate = new Date(document.getElementById("end-date").value);
    const dayCount = Math.ceil((endDate - startDate) / (1000 * 60 * 60 * 24)) + 1;

    let dayOptions = "";
    for (let i = 1; i <= dayCount; i++) {
      dayOptions += `<option value="Day ${i}">Day ${i}</option>`;
      schedule[`Day ${i}`] = [];
    }

    currentDay = "Day 1";

    container.innerHTML = `
      <label>Day 선택</label>
      <select id="day-select" onchange="changeDay()">${dayOptions}</select>
      <div id="day-places"></div>
      <button onclick="savePlaces(${scheduleId})">장소 저장</button>
    `;

    renderSchedule();
  }

  function changeDay() {
    currentDay = document.getElementById("day-select").value;
    renderSchedule();
  }

  function addToSchedule(name, address) {
    if (!currentDay) {
      alert("먼저 Day를 선택하세요.");
      return;
    }
    schedule[currentDay].push({ name, address, memo: "" });
    renderSchedule();
  }

  function renderSchedule() {
    const container = document.getElementById("day-places");
    container.innerHTML = "";

    const dayPlaces = schedule[currentDay];
    if (!dayPlaces || dayPlaces.length === 0) {
      container.innerHTML = "<p style='color: #888;'>이 일정에는 저장된 장소가 없습니다.</p>";
      return;
    }

    dayPlaces.forEach((place, idx) => {
      const item = document.createElement("div");
      item.innerHTML = `
        - ${place.name} (${place.address}) <small>${place.memo || ""}</small>
        <button onclick="showMemoBox(${idx})">메모</button>
        <button onclick="removePlace(${idx})">삭제</button>
      `;
      container.appendChild(item);

      if (openedMemoIndex === idx) {
        const memoBox = document.createElement("div");
        memoBox.innerHTML = `
          <input type="text" id="memo-input" value="${place.memo}" maxlength="50" placeholder="메모 입력">
          <button onclick="saveMemo(${idx})">저장</button>
        `;
        container.appendChild(memoBox);
      }
    });
  }

  function showMemoBox(idx) {
    openedMemoIndex = openedMemoIndex === idx ? null : idx;
    renderSchedule();
  }

  function saveMemo(idx) {
    const memo = document.getElementById("memo-input").value.trim();
    schedule[currentDay][idx].memo = memo;
    openedMemoIndex = null;
    renderSchedule();
  }

  function removePlace(idx) {
    if (confirm("이 장소를 해당 일정에서 삭제하시겠습니까?")) {
      schedule[currentDay].splice(idx, 1);
      renderSchedule();
    }
  }

  function savePlaces(scheduleId) {
    const places = [];
    Object.keys(schedule).forEach(dayKey => {
      const dayNum = parseInt(dayKey.replace("Day ", ""));
      schedule[dayKey].forEach(place => {
        places.push({
          day: dayNum,
          name: place.name,
          address: place.address,
          memo: place.memo
        });
      });
    });

    fetch("save_places.jsp", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ scheduleId, places })
    })
      .then(res => res.text())
      .then(msg => {
        alert("✅ 장소 저장 완료\n" + msg);
        location.reload();
      });
  }
</script>
<script>
  function fetchSchedules() {
    fetch("get_schedules.jsp")
      .then(res => res.json())
      .then(data => {
        const select = document.getElementById("existing-schedules");
        data.forEach(schedule => {
          const option = document.createElement("option");
          option.value = schedule.schedule_id;
          option.text = schedule.name + " (" + schedule.start_date + ")";
          select.appendChild(option);
        });
      });
  }

  function loadSelectedSchedule(idFromParam) {
    const scheduleId = idFromParam || document.getElementById("existing-schedules").value;
    if (!scheduleId) return;

    fetch("get_schedule_info.jsp?scheduleId=" + scheduleId)
      .then(res => res.json())
      .then(info => {
        document.getElementById("schedule-name").value = info.name;
        document.getElementById("start-date").value = info.start_date;
        document.getElementById("end-date").value = info.end_date;

        selectedTags = info.tags ? info.tags.split(",") : [];
        document.querySelectorAll(".tag-btn").forEach(btn => {
          const tag = btn.dataset.tag;
          if (selectedTags.includes(tag)) btn.classList.add("active");
          else btn.classList.remove("active");
        });
        renderSelectedTags();

        const startDate = new Date(info.start_date);
        const endDate = new Date(info.end_date);
        const dayCount = Math.ceil((endDate - startDate) / (1000 * 60 * 60 * 24)) + 1;

        schedule = {};
        for (let i = 1; i <= dayCount; i++) {
          schedule[`Day ${i}`] = [];
        }

        fetch("get_schedule_places.jsp?scheduleId=" + scheduleId)
          .then(res => res.json())
          .then(data => {
            data.forEach(place => {
              const key = "Day " + (place.day || 1);
              if (!schedule[key]) schedule[key] = [];
              schedule[key].push({
                name: place.name || "이름 없음",
                address: place.address || "주소 없음",
                memo: place.memo || ""
              });
            });

            const dayKeys = Object.keys(schedule);

            document.getElementById("schedule-setup").style.display = "none";
            document.getElementById("daily-schedule").innerHTML = `
              <label>Day 선택</label>
              <select id="day-select" onchange="changeDay()">
                ${dayKeys.map(k => `<option value="${k}">${k}</option>`).join("")}
              </select>
              <div id="day-places"></div>
              <button onclick="savePlaces(${scheduleId})">장소 저장</button>
            `;

            currentDay = "Day 1";
            document.getElementById("day-select").value = currentDay;
            changeDay();
          });
      });
}
</script>

<!-- ✅ Intro.js, Google Maps API, 온보딩 시작 -->
<script src="https://unpkg.com/intro.js/minified/intro.min.js"></script>
<script src="https://maps.googleapis.com/maps/api/js?key=<%= java.net.URLEncoder.encode(travelSetting("GOOGLE_MAPS_API_KEY"), "UTF-8") %>&libraries=places,geometry&callback=initMap" async defer></script>

<script>
  window.onload = function () {
  fetchSchedules();

  const params = new URLSearchParams(window.location.search);
  if (params.has("scheduleId")) {
    const scheduleId = params.get("scheduleId");
    loadSelectedSchedule(scheduleId);
  }

  const dontShowAgain = localStorage.getItem("planit_dont_show") === "true";
  if (!dontShowAgain) {
    const intro = introJs().setOptions({
      nextLabel: '다음',
      prevLabel: '이전',
      skipLabel: '건너뛰기',
      doneLabel: '완료',
      showProgress: true,
      overlayOpacity: 0.6,
      steps: [
        {
          element: document.querySelector('#schedule-container'),
          intro: "이곳에서 여행 일정을 생성하고 날짜를 설정할 수 있어요. 또한 일정을 불러와서 수정도 가능하답니다.",
        },
        {
          element: document.querySelector('#tag-buttons'),
          intro: "여행 분위기에 맞는 태그를 선택하세요!",
        },
        {
          element: document.querySelector('#search-container'),
          intro: "이곳에서 식당, 숙소, 관광지 등 체크한 장소에 따른 검색이 이루어져요!",
        },
        {
          element: document.querySelector('#map'),
          intro: "검색된 장소들이 이 지도에 표시됩니다!",
        },
        {
          element: document.querySelector('#results-content'),
          intro: `
            + 일정 버튼으로 일정에 추가할 수 있어요!<br><br>
            <label style="display:flex; align-items:center; gap:8px; font-size: 14px;">
              <input type="checkbox" id="dont-show-again" />
              <span>다시 표시 안함</span>
            </label>
          `
        }
      ]
    });

    // 체크 여부 확인 및 저장
    const saveOptOut = () => {
      const checkbox = document.querySelector(".introjs-tooltip #dont-show-again");
      if (checkbox && checkbox.checked) {
        localStorage.setItem("planit_dont_show", "true");
      }
    };

    intro.oncomplete(saveOptOut);
    intro.onexit(saveOptOut);
    intro.start();
  }
};
</script>
</body>
</html>
