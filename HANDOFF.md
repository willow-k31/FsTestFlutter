# 「🟢 리포트」 퍼블 전달 — 전체 (1~4차 + 11-18 시안 갱신, 2026-11-18)

Figma: FriendsScreen 통합앱 `zdLqTRWMXWdkxCXVESoJcJ` · 섹션 27921:49273 (11-18 시안 갱신 — 프레임을 새로 만들어 노드 번호가 37869:… 로 바뀜, 55개) → 프레임 56개 전부 · 화면 뷰 11개 · 상태 53개 + 공유 카드 10종 · 골든 63장 (1차 홈 · 스코어카드 목록, 2차 트레이닝 · 기록분석, 3차 클럽 기록 · 클럽 통계 · 클럽 상세 · 샷 데이터, 4차 스코어카드 상세 · 공유)
기준: 퍼블 스타터(app-design-main, 11-13 반영) · 허브 library-hub 11-13 (`design-library-hub/flutter_live` 그대로 — 토큰 · 컴포넌트 27종 · assets/app)

## 화면 뷰 리스트

| 화면 뷰 | 경로 | 상태 → Figma 프레임 |
|---|---|---|
| ReportHomeView (+ 제품 · 횟수 선택 시트, 데이터 집계 시트) | #/report/report_home | default 37869:29290 · empty 37869:28478 · sheetProduct 37869:29406 · sheetCount 37869:29527 · sheetDataInfo 37869:29649 |
| ReportScorecardListView (+ 유형 · 제품 시트) | #/report/scorecard_list | default 37869:28288 · best1 37869:28419 · empty 37869:28456 · sheetType 37869:28327 · sheetProduct 37869:28374 |
| ReportTrainingView | #/report/training | default 37869:29772 · empty 37869:29814 |
| ReportClubRecordView | #/report/club_record | default 37869:25597 · empty 37869:25619 |
| ReportClubStatsView (+ 클럽 · 횟수 시트) | #/report/club_stats | distance 37869:26032 · carry 37869:26131 · ballSpeed 37869:26230 · maxHeight 37869:26329 · launchAngle 37869:26428 · directionAngle 37869:26530 · backspin 37869:26632 · sidespin 37869:26734 · sidespinSheetCount 37869:26836 · sidespinSheetHandle 37869:26946 · empty 37869:27060 |
| ReportClubDetailView | #/report/club_detail | shotHybrid 37869:27160 · shotWood 37869:27212 · shotIron8 37869:27377 · targetDriver 37869:27264 · targetHybrid4 37869:27302 · targetIron8 37869:27340 |
| ReportShotDataRecordsView | #/report/shot_data_records | records 37869:25642 |
| ReportShotDataCompareView (+ 등급 · 클럽 시트) | #/report/shot_data_compare | compare 37869:25771 · compare2 (긴 상대 이름 — 11-18 시안에서 프레임이 빠짐, 상태는 남겨 둠) · compareSheetLevel 37869:25891 · compareSheetClub 37869:25960 |
| ReportScorecardDetailView | #/report/scorecard_detail | stroke18H 37869:29855 · team 37869:29993 · stroke9H 37869:30114 |
| ReportScorecardShareView (기본형 · 편집형 한 화면) + ReportScorecardShareCard | #/report/scorecard_share | default 37869:28592 · team 37869:28762 · incomplete 37869:28902 · background 37869:29072 · layout 37869:29136 · layoutTeam 37869:29238 / 카드 Default A~F (섹션 37869:30235) · Team A · C · E · F (섹션 37869:30527) |
| ReportAnalysisView (시트는 홈 제품 · 횟수 시트 재사용) | #/report/analysis | score 37869:27429 · driverDistance 37869:27589 · fairway 37869:27769 · gir 37869:27872 · parSave 37869:27948 · putting 37869:28163 · parSaveSheetProduct 37869:28016 · parSaveSheetCount 37869:28089 |

- 공용 줄: `contents/report_screen_list_item.dart` (Figma report/screenList — 홈 · 목록 모두 씀)
- 시안 예시 값: `report_home_samples.dart` · `report_scorecard_samples.dart`

### 리포트 홈 — 파라미터 · 콜백

| ViewData | 예 |
|---|---|
| viewState | loaded · empty |
| tabList · selectedTabIndex | ['스크린','트레이닝'] · 0 |
| handicapTitleText · productText · handicapSignText · handicapText | '나의 핸디' · 'Friends Screen Q' · '-' · '7.1' |
| statList (titleText · valueText · unitText) | 최대 비거리 239.2 m · 최소 퍼팅수 11 타 · 최저 타수 79 타 |
| characterImage · adImage · adCount · adIndex | 이미지 경로 · 3 · 0 |
| scorecardTitleText · scorecardCountText · scorecardSubText · scorecardList · allViewText | '스코어카드' · '3회' · (빈 상태 안내) · 줄 목록 · '전체보기' |
| analysisTitleText · analysisCountText(선택) · analysisSubText | '기록분석' · 개수 없음(11-18) · (빈 상태 안내) |
| sortList (text · hasArrow) · selectedSortIndex | Q▾ · 필터▾ |
| radarList (labelText · valueText · unitText · myRatio · averageRatio) | 드라이버 거리 112.7m · 샌드 세이브율 · 퍼팅 · 그린 적중률 · 페어웨이 안착률 |
| legendMeText · legendAverageText | '나' · '동급 평균' |
| analysisList (nameText · valueText · unitText · badgeText) | 평균 타수 90타 · 드라이버 거리 112.7m Bad … |

콜백: onTabTap · onHelpTap · onProductTap · onAdTap · onScorecardTap · onAllViewTap · onSortTap · onAnalysisTap · onNavigationTap · onQrTap / 시트 onOptionTap · onCloseTap

### 스코어카드 목록 — 파라미터 · 콜백

| ViewData | 예 |
|---|---|
| viewState | loaded · empty |
| titleText | '스코어카드' |
| adImage · adCount · adIndex | 이미지 경로 · 3 · 0 |
| bestTitleText · bestCountText · bestSubText · bestList | '베스트 스코어' · '3회' · (빈 상태 안내) · 카드 목록 (scoreText · unitText · courseText · dateText · gameMode(ReportGameMode — 멀티 · 챌린지만 아이콘) · 게임 배지) |
| allTitleText · allCountText | '전체' · '3회' |
| sortList (text · hasArrow · isSelected) | 유형▾ · 제품▾ · 18홀 · 9홀 |
| monthList (monthText · scorecardList) | '2023년 12월' + 줄 목록 |
| emptyText | '라운드 기록이 없어요.' |

콜백: onBackTap · onAdTap · onBestTap · onSortTap · onScorecardTap(monthIndex, index) / 시트 onOptionTap · onCloseTap

### 트레이닝 — 파라미터 · 콜백

| ViewData | 예 |
|---|---|
| viewState | loaded · empty |
| tabList · selectedTabIndex | ['스크린','트레이닝'] · 1 |
| recentClubTitleText · clubNameText · clubValueText · clubGradeIcon · clubImage · clubReflectionImage | '최근 연습한 클럽' · '드라이버' · '275.5m' · S 등급 · 클럽 그림 |
| statList (titleText · valueText · unitText) | 누적 연습 시간 10,290분 · 누적 연습 볼 수 211,118구 |
| adImage · adCount · adIndex | 광고 |
| swingTitleText · swingCountText · swingSubText · swingList (titleText · valueText · image) | '스윙영상' · 개수 없음(swingCountText 선택, 11-18) · 어프로치 20.1m |
| clubTitleText · clubCountText · clubSubText · clubList (dateText · averageText · clubText · valueText · gradeIcon) · allViewText | '클럽 측정' · 12월 10일 5구 평균 6번 아이언 130.5m · '전체보기' (빈 상태 null) |

콜백: onTabTap · onAdTap · onSwingTap · onClubTap · onAllViewTap · onNavigationTap · onQrTap

### 기록분석 — 파라미터 · 콜백

탭 6개는 화면 하나 — 위 기록 카드 6칸 중 고른 칸(selectedStatIndex)이 탭. 구분선 위(카드 · 제목 · 평균 · 꺾은선)는 같고 아래 detail 만 탭마다 다름: 반원(score · putting) · 부채꼴(driverDistance) · 페어웨이 지도(fairway) · 그린 지도(gir) · 제목과 평균만(parSave).

| ViewData | 예 |
|---|---|
| viewState | loaded (빈 상태 · 로딩 · 에러 시안 없음) |
| titleText · sortList (text · hasArrow · isSelected) | '기록 분석' · 프렌즈 스크린 Q▾ · 최근 N회▾ |
| statList (valueText · unitText · titleText) · selectedStatIndex | 90타 타수 · 222.7m 드라이버 거리 … · 2 |
| trendSummary | 제목 · 배지(Normal 등) · 나의 평균 60.9% · 동급 평균 78.3% |
| trendPointList (valueText · ratio) · trendAverageRatio | 90 · 88 · 78 · 92 · 117 (10개면 가로 스크롤) |
| detail (type · titleText · dateText · summary · donutList · shot · zoneList · countList) | '안착률 분석' · '2024.2.17' · 페어웨이 50% … |

콜백: onBackTap · onShareTap · onSortTap · onStatTap

### 2차 미리보기 연결

- 홈 '트레이닝' 탭 ↔ 트레이닝 '스크린' 탭 (replace)
- 홈 기록분석 줄 → 기록분석 같은 탭 (평균 타수 → score … 평균 퍼팅 → putting)
- 기록분석 카드 누름 → 그 탭, 제품 ▾ · 최근 5회 ▾ 칩 → 홈과 같은 제품 · 횟수 시트

### 4차 — 파라미터 · 콜백 (요약)

- **스코어카드 상세** ReportScorecardDetailViewData: titleText · storeText · dateText · courseText · regionText · outCourseText · inCourseText · gameType (stroke · match) · gameModeText · metaList · playerList (nameText · scoreText · scoreDiffText · avatar(image · teamLogo) · isMe · memberCountText · memberList · isExpanded · halfList(par · score · putt · match 줄)) · ranking(제목 null 이면 없음) · swing · round(roundEmptyText) · hole(OUT/IN · 지도 · 홀 정보) · shot(허브 AppShotRowData). 콜백 onBackTap · onShareTap · onScorecardExpandedChange · onTeamMemberTap · onRankingRefreshTap · onSwingTap · onHoleSideChange · onHolePrevTap · onHoleNextTap. 세 상태 모두 같은 ViewData — 스트로크 / 매치 · 18H / 9H 는 데이터로만 다름
- **스코어카드 공유** ReportScorecardShareViewData: titleText · basicText/editText · mode (basic · edit) · basicCard (nameText · courseText · scoreText · dateText · halfList · isIncomplete) · shareCard · editTabList/editTab (배경 · 레이아웃 · text) · backgroundList · selectedBackgroundIndex · layoutList · saveText · shareText · toastText · toastId. 콜백 onBackTap · onModeTap · onEditTabTap · onBackgroundTap · onLayoutTap · onSaveTap · onShareTap · onToastClose. 시안의 공유 · 편집은 앱 바가 같고 위 토글만 바뀌어 화면 하나로 만듦
- **공유 카드** ReportScorecardShareCard (360×360): layout a~f · background(이미지) · nameText · courseText · dateText · scoreText · outList/outTotalText · inList/inTotalText. 팀 카드는 같은 위젯에 DN/UP/AS 값

### 4차 미리보기 연결

홈 · 스코어카드 목록의 스코어카드 줄 · 베스트 카드 → 스코어카드 상세 → 공유 아이콘 → 공유(기본형) ↔ 편집형(배경 · 레이아웃 탭, 레이아웃 고르면 카드 바뀜), 이미지 저장 → 토스트

### 3차 — 파라미터 · 콜백 (요약)

- **클럽 기록** ReportClubRecordViewData: viewState · titleText '클럽 측정' · tabList ['기록','클럽별 통계'] · emptyTitleText · emptySubText · groupList (dateText '2023년 12월' · countText · unitText · itemList (dateText · averageText · clubText · valueText · gradeIcon)). 콜백 onBackTap · onTabTap · onRecordTap(groupIndex, itemIndex). 줄은 허브 AppReportTrainingList 사용 (트레이닝 화면의 같은 줄은 자체 위젯 — 허브 것으로 맞출지 검토)
- **클럽 통계** ReportClubStatsViewData: viewState · titleText · tabList · emptyTitleText · emptyText · sortList · statList (8칸) · selectedStatIndex (= 탭) · averageText '누적 14회 평균' · legendList · pointList (valueText · ratio · badgeText · isHighlighted) · previousPointRatio · barList (valueText · ratio · dateText · badgeText · isHighlighted · color). 콜백 onBackTap · onTabTap · onSortTap · onStatTap. 그래프 값은 시안에서 8탭 모두 같고 고른 카드 · 범례 · 막대 색만 다름
- **클럽 상세** ReportClubDetailViewData: titleText '4월 2일' · clubNameText · clubValueText · clubGradeIcon · clubImage(바닥 반사 포함 110×100 한 장) · tabList ['샷분포도','목표적중률'] · selectedTabIndex · shot (앞뒤 · 좌우 차이, 영역 · 점 위치 비율) · target (type lane · circle, rateList 4개) · dataTitleText · dataCountText · cardList (titleText · valueText · isDisabled '데이터 준비중') · allViewText. 콜백 onBackTap · onTabTap · onAllViewTap
- **샷 데이터 내기록** ReportShotDataRecordsViewData: titleText '드라이버 샷 데이터' · tabList ['내기록','평균기록 비교'] · categoryTitleText '구질' · rowList (nameText · unitText) · columnList (titleText · valueList) — 항목 열 고정, 구질 열 가로 스크롤. 콜백 onBackTap · onTabTap
- **샷 데이터 비교** ReportShotDataCompareViewData: myImage · myNameText · vsText · compareImage · compareNameText · statList (myValueText · myUnitText · nameText · compareText '평균보다 +2.0' · isBetter · otherValueText · otherUnitText). 콜백 onBackTap · onTabTap · onCompareTap (이름 ▾ → 등급 시트)

### 3차 미리보기 연결 (가정 — 시안에 연결 없음)

트레이닝 '클럽 측정' 전체보기 → 클럽 기록 ↔ (탭) 클럽 통계 / 트레이닝 · 클럽 기록 줄 → 클럽 상세 → '모든 기록 보기' → 샷 데이터 내기록 ↔ (탭) 비교. 클럽 통계 카드 누름 → 그 탭, 드라이버 ▾ → 클럽 시트, 최근 5회 ▾ → 횟수 시트. 클럽 상세 탭은 같은 클럽 상태로 (없으면 가까운 클럽: hybrid ↔ hybrid4, wood ↔ driver)

### 1차 미리보기 연결 (가정)

- 홈 '전체보기' → 스코어카드 목록. 스코어카드 줄 · 베스트 카드 · 광고 · 트레이닝 탭 · 내비 → "시안 없음"
- 어느 탭이 어느 시트를 여는지는 Figma 에 연결이 없어 추정:
  - 홈: 'Friends Screen Q ▾' · Q 칩 → 제품 선택, 필터 칩 → 횟수 선택, ? → 데이터 집계
  - 목록: 유형 칩 → 유형 시트, 제품 칩 → 제품 시트
- 18홀 · 9홀 칩은 고른 모양만 바뀜

## 인터랙션 (허브 library-hub 11-13 기준)

코드에서 `// ── 인터랙션 시작: … ──` ~ `// ── 인터랙션 끝: … ──` 으로 표시.
- **카드 리플 (motion-ripple · 허브 AppCardInk)** — 화면에서 그린 카드 5종: 스코어카드 줄(report/screenList) · 베스트 카드 · 클럽 측정 줄(report/trainingList) · 기록분석 기록 카드 · 클럽 통계 기록 카드. 고른(초록) 카드는 AppRipple.onBrand, 나머지 onLight
- **바텀시트 열림** — 앱은 허브 `AppBottomSheet.show`(아래에서 올라옴 · 딤 서서히 · 끌어 내려 닫기). 미리보기도 같은 설정의 `nav.showSheet`(preview/lib/routes.dart)로 염. `?state=sheet…` 정지 화면 · 골든은 그대로
- **토글 고른 칸 스프링 (motion-spring)** — 스코어카드 상세 홀 공략 기록 OUT/IN. 허브 AppContainer 는 움직임 없는 AppToggleTextRound 를 써서, 이 패키지 사본(components/container/app_container.dart)만 같은 모양의 허브 AppToggleContents(textRound)로 바꿈 → 허브 반영 요청. 미리보기에서 눌러 전환됨(홀 지도 · 기록 내용은 시안 없음)
- **기본형 · 편집형 토글 스프링 (motion-spring)** — 스코어카드 공유. 화면은 원래 허브 AppToggleContents(textSquare)를 씀. 미리보기가 누를 때마다 화면을 새로 열어(nav.replace) 모션이 안 보였던 것을 같은 화면에서 값만 바꾸도록 고침. 편집 탭(배경 · 레이아웃, 허브 AppTabCombination)은 허브에 모션이 없어 바로 바뀜
- **허브 컴포넌트에 이미 들어 있는 것 (따로 손대지 않음)**: 버튼 리플(AppButton · 버튼 조합) · 하단 내비 아이콘 바운스 · 스코어카드 접기/펼치기(motion-smooth) · 라디오 시트 체크 나타남
- **미리보기 연결 규칙**: 같은 화면 안의 변화(토글 · 탭 · 카드 고르기)는 PreviewState 로 값만 바꿈 — 실제 앱 Cubit(emit(copyWith)) 과 같은 방식. nav.replace 는 다른 화면 · 정지 상태 링크에만 (PreviewNav.replace 주석). 공유 토글 · 홀 OUT/IN · 클럽 상세 탭 · 기록분석 · 클럽 통계 기록 카드 고르기에 적용
- 넣지 않은 것 (허브에 정한 인터랙션 없음): 줄(row) · 칩 · 광고 배너 · 아이콘 버튼 · 공유 썸네일 고르기

## 11-18 시안 갱신 반영

Figma 리포트 섹션 프레임을 새로 만들어 노드 번호가 모두 37869:… 로 바뀜 (위 표 갱신). 바뀐 것과 반영:
- **간격**: containerContentsDefault 콘텐츠 슬롯 gap 10(줄 사이 · 버튼 위), 스코어카드 목록 정렬 칩 → 목록 30, 스코어카드 상세 홀 지도 → 홀 넘김 줄 20. 화면 마지막 컨테이너는 아래 40 이 컨테이너 안으로 → `AppContainer(isLast: true)`
- **바텀시트**: checkOneline → `AppRowRadioSheet`(하나만 고름 · 첫 줄 선택), 콘텐츠 아래 40, 중복 항목 정리. 데이터 집계 시트는 묶음 1개 · 핸들바 없음. 클럽 통계 클럽 시트는 9줄이 다 보이도록 maxHeight document
- **제목 옆 개수 빠짐**: 기록분석 · 스윙영상 · 클럽 측정 · 나의 샷 데이터 · 랭킹보드 · 라운드분석 · 홀 공략 기록 · 샷 기록 (각 CountText 를 선택 값으로)
- **칩 줄 정리**: 홈 기록분석 Q · 필터 / 기록분석 제품 · 횟수 / 클럽 통계 클럽 · 횟수(빈 상태 50%) / 스코어카드 목록 유형 · 제품 · 18홀 · 9홀
- **스코어카드 줄 · 베스트 카드**: 경기 방식 아이콘이 줄마다(스트로크 · 포섬 · 대회 · 멀티 · 챌린지 — `ReportGameMode`), 배지 조합 다양, 점수 회색 줄(`isScoreDimmed`), 베스트 카드 테두리를 안쪽으로(2px 높이 차이 해소)
- **등급 · 그림**: 기록분석 배지 Good brand · Normal grey500 · Bad S5, 클럽 기록 B, 클럽 상세 클럽별 등급 · 그림 · 머리 회색 바탕 고정, 라운드분석 등급 S · B · A · C
- **스코어카드 상세**: 라운드분석 표 머리 46 → 40 (허브 AppRoundTableHeader 사본만 수정 — 허브 요청), 9H 한 묶음, OUT 선택, 내 랭킹 줄 brand 색, 전/후반 구분선 border/secondary
- **공유**: 편집형 'text' 탭 삭제, PUTT 합계 contents/secondary, 카메라 아이콘 초록
- 바뀌지 않음(레이어 이름만): 상태바 · 광고 인디케이터 · 드롭다운 · 도움말 · 팀원 아이콘 · 기록분석 제목
- 사라진 프레임: 샷 데이터 비교 긴 이름(compare2) — 상태는 남겨 둠

### 11-18 허브 요청 추가
- AppRoundTableHeader 높이 40 · AppShotTable 줄 선 0.5 · 낙하 지점 두 줄 · O.B/Penalty 색(score/eagle) · AppScorecard 펼친 카드 끝 구분선 · AppRankingListSingle brand 색 옵션 · 스크롤 막대 손잡이 비율 · 등급 배지 A · B · C · 옵션 시트 최대 높이(시안 592 > 482)

### 11-18 시안 확인
- 스코어카드 줄 점수 회색의 의미 (미완료 라운드?)
- 홈 데이터 집계 시트 · 목록 시트 프레임의 뒤 화면이 기본 프레임과 다름 (123회 · 칩 3개) → 기본 프레임 기준으로 그림
- 접힌 스코어카드 화살표가 펼친 것과 같은 ^

## 먼저 결정할 것

0. **공용으로 뺄 것** — clubInfo(클럽 이름 · 거리 · 등급 · 그림)가 트레이닝 · 클럽 상세에 거의 같은 코드로 두 벌, report/trainingList 줄도 트레이닝(자체) · 클럽 기록(허브 AppReportTrainingList) 두 방식 → 메뉴 공용 파일 하나로 합치기 권장

1. **AppButton 가운데 정렬** — MY 와 같은 문제(허브 11-13 에도 그대로). 이 패키지 사본에만 `mainAxisAlignment: center` 를 더함 (components/button/app_button.dart). 허브 요청 필요.
2. **허브 AppVenueState 중복** — app_row_card · app_row_list 두 곳에 같은 enum 이 있어 배럴 한 줄 import 가 깨짐. 배럴에서 app_row_list 쪽을 hide. 허브 요청 필요.
3. ~~시트 항목 고르기~~ — 11-18 시안에서 라디오(common/radioSheet, 하나만 고름)로 정해짐 → 반영.
4. **'Q ▾' · '제품 ▾' 칩이 거르는 것** (known-issues 결정 대기 항목)

## 토큰 대기 (가까운 토큰 · named const + 주석)

- 스코어카드 상세: Top 묶음 사이 18, 매장 · 날짜 줄 48, 세로 구분선 9, 카드 사이 24, 랭킹 상자 360, 홀 지도 248
- 스코어카드 공유 (ReportScorecardShareStyle 에 모음): 카드 360, 썸네일 90, 띠 홀 칸 14, 점수 줄 36, 제목 칸 44, 기본형 아래 띠 48 · gray/700, 로고 132×16, 선택 흰 막 60%, C 합계 칩 20%, 기본형 카드 그림자 0 0 20 10 #162B4F 2% (AppShadow 에 없음), 레이아웃별 딤 그라데이션 · 곱하기
- 클럽 통계: 빈 상태 흐림 50%, 날짜 글자 80%, 막대 폭 24, 꺾은선 점 14, 범례 막대 14×4, 카드 최소 높이 78, 두 번째 색 functional/s1 #FF9D88 → 값이 같은 score/eagle · 막대 #FFD9D0 → score/birdie
- 클럽 상세: report/clubDataCard 칸 높이 108, 반투명 30% (대각선 · 타원 · 과녁), clubInfo 크기 (트레이닝과 같음)
- 샷 데이터: functional/s1 #FF9D88 (평균보다 나쁨 문구) → score/eagle, 표 칸 높이 56, 프로필 열 폭 105, 비교 줄 글자 상자 19 · 13
- 트레이닝: 클럽 이미지 영역 110×100 · 그림 107×78, 바닥 반사 104×26 · 투명도 6%, 누적 기록 세로선 24, report/trainingList 최소 높이 88
- 기록분석: (11-27 컬러 수정으로 반원 하늘색 hex 없어짐 — functional/s3 원시 색), 제목↔그래프 40 (s-40, gap 토큰 없음 → padding/container/lg), 기록 카드 최소 높이 78, 그래프 점 9, 기록 줄 폭 260, 꺾은선 · 부채꼴 · 반원 배치 좌표

- 공용 줄: 최소 높이 88, 구분선 길이 9
- 홈: 빈 상태 흐림 50%, 기록 칸 세로선 24, 광고 배너 90, 그래프 값 알약 높이 20 · 바탕 #1FA856(primary-green/700 — AppRawColors 에 없음, background/brand 로 대신), 범례 점 8, 그래프 '나' 채움 brand 30%, 그래프 · 캐릭터 배치 좌표, 분석 목록 여백(시안 raw 24 · 20)
- 목록: 베스트 카드 폭 184 · 최소 높이 188, 광고 배너 90

## 아이콘 이름 확인 필요 (허브 Icons 에 없음)

- assets/app/scorecard: gameHoleinone · gameEagle · gameCondor · gameAlbatross · 경기 방식 modeCompetitionSm(트로피) · modeMultiSm · modeChallengeSm · modeChallengeLg(불꽃) — 스트로크 · 포섬은 report/gameModeStrokeSm · FoursomeSm
- 등급 배지 (허브에 S 만 있음): images/img/reportGradeBMd · reportGradeALg · BLg · CLg, report/scorecardGradeA · B · C (22) — 허브 추가 요청
- 클럽 그림 (클럽 상세, 3x · 반사 포함): images/img/reportClubImgDriver · Hybrid · Iron
- assets/app/report: help · share (기록분석 앱 바 공유)
- 트레이닝 등급 flGrade LevelS → 허브 scorecard/gradeS 로 대신 (Lg 에서 S 비율 약 1px 차이)
- 기록분석 지도 그림 (Figma 원본 SVG, images/img): reportAnalysisBall · FairwayMap · Hazard · Green10m · Green5m · Green3m · Flag
- 샷 데이터: img/Profile Default → images/img/reportProfileDefault.svg, 등급 S Md → 허브 row_card/flaGradeLevelSMd
- 스코어카드 상세: gameModeStrokeSm · gameModeFoursomeSm, 팀 로고 scorecardTeamAce · Epic · Best
- 스코어카드 공유: biLogo · scorecardShareCharacter · course · scorecardShareCamera · scorecardSharePic, 썸네일 scorecardShareLayoutA~F, 배경 images/bg/scorecardShareCharacter.png (캐릭터 그림)
- 트레이닝 클럽 그림 (1x): reportClubDriver.png · reportClubDriverReflection.png
- 허브 아이콘으로 대신: arrow/filled → input/filledDown, arrow/title → row/titleForward, gameMode Multi → row_card/gameModeMultiLg
- 이미지 (1x 만 있음 — @2x · @3x 필요, 서버 이미지인지 확인): images/img/reportCharacter.png · reportAdBanner.png · scorecardAdBanner.png

## 허브에 없는 컴포넌트를 화면 부분으로 그림

report/screenList · report/analysisItem · report/bestScoreCard · report/trainingList · report/statisticsCard (4열 카드 포함) · report/recordCountList · report/clubDataCard · 막대 + 꺾은선 그래프 · 범례 · 샷분포도 · 목표적중률 과녁 · 샷 데이터 표 · VS 프로필 · 비교 카드 줄 · courseInfo · 랭킹 상자 · 홀 넘김 줄 · 팀 로고 아바타 · 공유 카드 6레이아웃 · 18홀 띠 · 배경 · 레이아웃 고르기 칸 · 기본형 점수 줄(허브 AppScoreRow 여백이 시안과 달라 줄만 따로, 칸은 허브 셀) · Match 합계 칸(허브 MatchCell 폭 20 에서 '7DN' 잘림) · clubInfo · 오각 · 꺾은선 · 반원 · 부채꼴 그래프 · 페어웨이 · 그린 지도(SVG + 글자) · 나의 핸디 카드 · 광고 배너 · 데이터 집계 시트 콘텐츠 · 시트 딤 레이어(미리보기 · 골든용)

## 시안 없음

- 공통: 로딩 · 에러
- 트레이닝: 스윙영상 상세 · 클럽 측정 상세 · 클럽 측정 전체보기, 클럽 이미지 없을 때, 등급 S 외(A~E)
- 기록분석: 빈 상태, 공유, 유형 · 날짜순 · 18홀 · 9홀 칩
- 스코어카드 상세: 로딩 · 에러 · 빈 상태, 스윙영상 결과, OUT/IN 전환 · 이전/다음 홀, 랭킹 새로고침 / 공유: 팀 배경 탭, 팀 레이아웃 B · D, 코스 배경 사진, 카메라 · 앨범 · 공유 시트
- 클럽 통계 · 기록: 거르기 칩 결과, 그래프 누름 / 클럽 상세: 빈 상태, 하이브리드 · 우드 목표적중률, 드라이버 · 하이브리드4 샷분포도, 클럽별 이미지(모두 드라이버 그림) / 샷 데이터: 빈 상태, 클럽 시트를 여는 버튼
- 스코어카드 상세, 기록분석 상세, 트레이닝 탭, 유형 · 날짜순 칩 시트(홈), 날짜순 정렬, 광고 이동, 시트에서 고른 뒤 결과 목록

## 시안 · 문구 확인

- 목록 시트 프레임의 칩 줄이 기본 프레임과 다름 (제품 칩 없음, 18홀 선택)
- 홈 시트 시안 바탕이 옛 화면 ('Contents Title')
- 빈 상태에서도 개수 '3회' 그대로
- 예시 날짜 '10월 50일'
- 칩 줄과 '2023년 12월' 사이 간격 0
- 프레임 폭 375 (규칙은 360), 상태바 · 앱 바 인스턴스 360
- 트레이닝: 스윙영상 빈 상태 안내가 '가상 스코어' (영상인데 스코어)
- 기록분석: 그래프 숫자와 그림이 안 맞음 — 반원 12% · 21% · 7% ↔ 조각 크기 ↔ 기록 줄 횟수, 꺾은선 6번째 점 92 가 117 높이, 드라이버 각도 15.3° ↔ 그린 선 약 30° (코드는 그림 기준 비율로 그림)
- **시안 예시 프로필 사진이 실제 인물 사진** (샷 데이터 비교 · 스코어카드 상세 라이언 · 차은우) — 패키지에는 넣지 않고 샘플은 기본 프로필(img/Profile Default)로 그림. 시안 예시 사진 교체 권장
- 스코어카드 상세: 9H 정보 줄 '18H', 접힌 카드 화살표 방향(시안 ^ · 허브 v)
- 스코어카드 공유: layout_team 시안 선택 테두리 2개(A · C — 코드는 A 만), 편집형 팀 '2UP' ↔ 템플릿 '3UP', 레이아웃 E 딤 없음, 사진 위 글자 그림자(shadow/text-image) 미연결
- 클럽 상세: header 360 인스턴스라 클럽 이름이 왼쪽 끝(x 0)에 붙음 → 코드는 좌우 18 넣음, '좌,우 차이' 띄어쓰기, 하이브리드 ↔ 하이브리드 4 같은 클럽인지
- 클럽 통계: 막대 숫자 단위가 탭과 상관없이 m, empty 범례 하나인데 막대 두 색
- 클럽 기록: 묶음 개수 모두 '3회' (10월 · 9월은 줄 2개)
- 샷 데이터: '평균보다 ±n' 좋음 · 나쁨 색 규칙 미정, 등급 · 클럽 시트 줄 전부 체크 · 중복
- ~~기록분석: 기록 줄 왼쪽 점이 모두 같은 분홍색~~ → 11-27 시안 수정 반영 (점 = 조각 색, 파는 흰 점 + gray/200 테두리)
- 기록분석: AppAppBar 오른쪽 아이콘이 설정 · 닫기 고정이라 공유 아이콘을 같은 자리에 얹어 그림 → 허브에 아이콘 자리 요청

## 남은 시각 차이

- 스코어카드 상세 (모두 허브 쪽 — 허브 요청 대상): 줄 제목 정렬(시안 가운데 · 허브 왼쪽), 'Match' → 'MATCH', 펼친 카드 끝 구분선 1px 추가, 샷 표 위 선 색 · 줄 선 두께 · 긴 낙하 지점 이름 잘림 · 스크롤 바 간격, 매치 범례 색
- 스코어카드 공유: 토스트 좌우 여백 12 (시안 18), F 상자 높이 98.6 (시안 100)
- 시트 높이: 허브 최대 높이(option 482 · document 630)를 따라 시안보다 낮게 열리는 시트 있음 (클럽 통계 클럽 시트 · 샷 데이터 등급 시트)
- 클럽 상세 clubInfo 여백 차이 (이름 +18), 샷 데이터 비교 단위 간격 2~5px (시안 단위 상자 고정 폭)
- 기록분석 고른 카드(초록) 흰 글자가 Flutter 에서 시안보다 살짝 굵어 보임 (굵기 값은 같음)
- 트레이닝 바닥 반사: 시안 multiply → 투명도로 그림, 썸네일 글자 · 그림자는 허브 AppThumbnail 기준으로 조금 진함

- 시트: 시안은 프레임 아래로 넘쳐 잘림, 구현은 허브 최대 높이(482)로 화면 아래에 붙음 · 핸들바 54 (시안 50, 허브 남은 차이)
- AppSort 기본 상태 화살표 색 contents/secondary (시안 #ADB9C2)
- 그래프 축 각도 최대 약 5°
- 베스트 카드 두 줄 이름 193 (시안 191) → 아래 2px
- 광고 · 캐릭터 이미지 1x

## 남은 프레임

없음 — 「🟢 리포트」 56 프레임 전부 퍼블.

## 확인 방법

```
dart analyze              # flutter analyze 는 한글 경로에서 analysis server 가 죽음
flutter test test/golden  # 골든 63장
flutter run -d chrome -t preview/lib/main.dart
```

웹 미리보기: https://willow-k31.github.io/FsTestFlutter/ — main 에 푸시하면 `.github/workflows/pages.yml` 이 웹을 빌드해 gh-pages 브랜치에 올림 (1~2분 뒤 반영)
