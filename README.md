# Plan It · 여행 일정 플래너

**지도에서 장소를 찾고 날짜별 여행 일정을 만든 뒤, 다른 사람과 공유하는 웹 애플리케이션입니다.**

JSP, JDBC, JavaScript로 구현한 여행 계획 프로젝트입니다. 식당·숙소·관광지 등을 검색해 여행 일정에 담고, 장소별 메모를 남길 수 있습니다. 게시판에서 자신의 일정을 공유하거나 다른 사용자의 일정을 내 여행으로 복사할 수도 있습니다.

## 주요 기능

### 지도 기반 장소 검색

- Google Maps 지도와 Places 기반 장소 검색 및 자동완성
- 식당, 숙소, 관광지, 병원 유형별 검색
- 검색 반경, 최소 평점, 최소 리뷰 수 조건 설정
- 검색 결과의 지도 마커 표시 및 Google Maps 링크 제공

### 여행 일정 관리

- 여행 이름, 시작일·종료일, 태그를 설정해 일정 생성
- 여행 기간에 맞춰 Day별로 장소 추가·삭제
- 장소 이름, 주소, 메모 저장
- 기존 일정을 불러와 장소 목록과 메모 수정
- 내 여행 목록에서 일정과 날짜별 장소 조회, 일정 삭제

### 여행 공유 게시판

- 내 여행 일정을 첨부해 게시글 작성
- 게시글 상세 화면에서 공유된 일정의 장소와 메모 확인
- 다른 사용자의 일정을 내 계정으로 복사
- 게시글 및 댓글 작성·수정·삭제
- 제목, 작성자, 태그, 댓글 내용으로 게시글 검색

### 회원 기능

- 회원가입 및 아이디 중복 확인
- 세션 기반 로그인·로그아웃
- 내 정보 조회 및 비밀번호 변경

## 사용 흐름

1. 회원가입 후 메인 화면에서 로그인합니다.
2. **여행 시작하기**에서 여행 이름, 기간, 태그를 입력해 일정을 생성합니다.
3. 지도에서 장소를 검색하고 원하는 날짜에 추가한 뒤 메모와 함께 저장합니다.
4. **내 여행**에서 저장한 일정을 확인하거나 플래너에서 다시 불러와 편집합니다.
5. **게시판**에서 일정을 첨부한 글을 작성하거나, 다른 사람이 공유한 일정을 내 여행으로 복사합니다.

## 기술 구성

| 구분 | 사용 기술 |
| --- | --- |
| 화면 | HTML, CSS, JavaScript |
| 서버 | Java, JSP, HTTP Session |
| 데이터베이스 | MariaDB, JDBC, PreparedStatement |
| 외부 API | Google Maps JavaScript API, Places |
| 비동기 통신 | Fetch API, JSON, `org.json` |
| 실행 환경 | Apache Tomcat, JDK |

별도의 웹 프레임워크 없이 JSP 파일에서 화면 렌더링과 요청 처리를 수행합니다. 브라우저의 JavaScript가 JSP 엔드포인트로 일정과 장소 데이터를 요청하고, 서버는 JDBC를 통해 MariaDB에 접근합니다. DB 연결과 외부 설정을 읽는 공통 코드는 `WEB-INF/jspf/config.jspf`에 있습니다.

## 주요 파일

| 파일 | 역할 |
| --- | --- |
| `index.jsp` | 서비스 소개, 로그인 모달, 주요 화면 진입 |
| `plan.jsp` | 지도 검색, 일정 생성, 날짜별 장소·메모 편집 |
| `my_plans.jsp`, `my_trips.jsp` | 내 여행 목록 화면과 목록 데이터 조회 |
| `create_schedule.jsp`, `save_places.jsp` | 일정 생성 및 장소 저장 |
| `get_schedules.jsp`, `get_schedule_info.jsp`, `get_schedule_places.jsp` | 플래너의 기존 일정 불러오기 |
| `get_places.jsp`, `delete_schedule.jsp` | 내 여행의 장소 조회 및 일정 삭제 |
| `board.jsp`, `write_post.jsp`, `post_detail.jsp` | 공유 게시판, 글 작성, 상세 조회 |
| `submit_post.jsp`, `edit_post.jsp`, `delete_post.jsp` | 게시글 저장·수정·삭제 |
| `copy_schedule.jsp` | 공유된 일정과 장소를 내 여행으로 복사 |
| `addComment.jsp`, `update_comment.jsp`, `delete_comment.jsp` | 댓글 작성·수정·삭제 |
| `signup.jsp`, `signup-process.jsp`, `check-username.jsp` | 회원가입 및 아이디 중복 확인 |
| `login-process.jsp`, `logout.jsp` | 로그인·로그아웃 처리 |
| `profile.jsp`, `change-password.jsp` | 내 정보 조회 및 비밀번호 변경 |
| `WEB-INF/jspf/config.jspf` | 환경 설정 로딩과 JDBC 연결 공통 함수 |
| `.env.example` | DB 및 지도 API 설정 예시 |

## 데이터 구성

주요 기능에서 사용하는 테이블은 다음과 같습니다. 아래는 소스의 SQL을 기준으로 정리한 역할이며, DB 생성 스크립트는 아닙니다.

| 테이블 | 저장 내용 |
| --- | --- |
| `register` | 이름, 아이디, 비밀번호 해시, 전화번호 |
| `schedules` | 작성자 아이디, 여행 이름, 기간, 태그, 생성 시각 |
| `schedule_places` | 일정 ID, 여행 일차, 장소 이름, 주소, 메모 |
| `posts` | 작성자 아이디, 첨부 일정 ID, 제목, 본문, 태그, 작성 시각 |
| `comments` | 게시글 ID, 작성자 아이디, 댓글 내용, 작성 시각 |

하나의 여행 일정에 여러 장소가 연결되고, 게시글은 여행 일정을 참조합니다. 일정 복사 시에는 여행 정보와 해당 일정의 장소·메모를 함께 복사합니다.

## 실행 준비

저장소에는 원본 DB 스키마, 초기 데이터, 의존 라이브러리와 Maven/Gradle 빌드 설정이 포함되어 있지 않습니다. 실행하려면 DB와 Tomcat 배포 환경을 별도로 준비해야 합니다.

1. JSP를 실행할 수 있는 Tomcat과 JDK를 준비합니다. 공통 설정 코드는 Java 8 이상 문법을 사용합니다.
2. MariaDB에 데이터베이스와 전용 계정을 생성하고, JSP의 SQL에 맞춰 테이블과 컬럼을 준비합니다.
3. MariaDB JDBC 드라이버와 `org.json` JAR 파일을 배포할 애플리케이션의 `WEB-INF/lib`에 추가합니다. 라이브러리 버전은 저장소에 고정되어 있지 않습니다.
4. `.env.example`을 저장소와 Tomcat의 `webapps` 디렉터리 바깥에 `.env`로 복사하고 실제 설정을 입력합니다.
5. Tomcat 프로세스에 `TRAVELPLANNER_ENV_FILE` 환경변수로 해당 파일의 절대 경로를 지정합니다.
6. JSP, 이미지 등 웹 애플리케이션 파일과 `WEB-INF`를 Tomcat의 루트 컨텍스트(`ROOT`)에 배포하고 서버를 시작합니다. 소스에 `/index.jsp` 같은 절대 경로가 있어 루트 배포를 기준으로 합니다.
7. 기본 포트 설정이라면 `http://localhost:8080/index.jsp`로 접속합니다.

### 환경 설정

| 설정 | 설명 |
| --- | --- |
| `DB_URL` | MariaDB JDBC 접속 URL |
| `DB_USER` | DB 접속 계정 |
| `DB_PASSWORD` | DB 접속 비밀번호 |
| `GOOGLE_MAPS_API_KEY` | Google Maps와 Places에 사용할 브라우저 API 키 |

PowerShell에서 Tomcat을 실행하는 예시입니다.

```powershell
$env:TRAVELPLANNER_ENV_FILE = 'C:\private\travelplanner\.env'
& 'C:\path\to\tomcat\bin\catalina.bat' run
```

서비스나 IDE로 Tomcat을 실행한다면 해당 실행 구성에 환경변수를 지정해야 합니다. 설정은 프로세스 환경변수를 우선하고, 값이 없으면 지정한 외부 `.env`에서 읽습니다. `.env`는 UTF-8의 `KEY=value` 형식이며 설정 변경 후에는 Tomcat을 재시작해야 합니다. 실제 `.env`와 `.git` 등 개발용 파일은 웹 루트에 배포하지 않습니다.

Google Maps API 키는 브라우저에서 사용하므로 허용 웹사이트와 API 사용 범위를 설정해야 합니다.
