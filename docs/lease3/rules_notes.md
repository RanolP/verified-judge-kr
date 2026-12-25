# lease3 규칙 메모 (새 구조)

대상: `VerifiedJudgeKr/Civil/Lease/Rules.lean`, `docs/lease3/rules.json`. 사람 검토 전이다.

## 결론 술어

권리마다 본문 요건과 막는 사유를 따로 둔다(cit52의 `Denied`/`Excepted`와 같은 생각).

| 권리 | 본문 요건(조문 문언) | 막는 사유(단서·법리) |
|---|---|---|
| 대항력(제3조 제1항) | `Opposable` | `OppDefeated` |
| 확정일자 우선변제권(제3조의2 제2항) | `Priority` | `PriDefeated` |
| 소액임차인 최우선변제권(제8조 제1항) | `SmallPriority` | `SmallDefeated` |

- 법원이 권리를 인정했으면 본문 요건을, 문언상 요건이 빠져 부정했으면 `¬ …`를, 법리상 사유로 부정했으면 `…Defeated`를 증명한다.
- 본문 요건이 증명되어도 막는 사유가 없다는 뜻은 아니다. 막는 사유가 "없음"은 전제로 삼지 않았다.
- 약한 목표(`weak_goals`): `LeaseCovered w`, `Perfected w`, `SmallTenant w`. 법원이 그 요건 하나만 판단한 쟁점에 쓴다.

## 옛 Bool 입력이 무엇으로 바뀌었나

| 옛 입력 | 새 구조 |
|---|---|
| `kind` | 없앰. 목표 술어(`Opposable`/`Priority`/`SmallPriority`)로 고른다 |
| `date`(쟁점마다 뜻이 다른 날짜, 없으면 선고일) | 원자 사실 `delivered`, `registered`, `fixedDate`, `rivalDate`, `seniorDate`, `auctionReg`, `demandCutoff`로 나눔. 선고일은 쓰지 않는다 |
| `genuine` | 원자 사실 `leased`(계약 체결), `premises`(목적물이 어떻게 적혀 있나), `lessor`(임대인이 소유자인가) + 평가 `sham`(통정허위표시), `residentialUse`(주택으로 적혀 있지 않은 건물이 실제로 주거용 건물인가), `lessorAuthorized`(임대권한) |
| `delivered`, `registration`(Bool) | 원자 사실 날짜 `delivered`, `registered` + 평가 `regPublic d`(그 날 주민등록에 공시 효력이 있다). 문언 요건은 `RequisitesBy`, 공시 효력 없음은 `NoNoticeBefore`(막는 사유) |
| `maintained` | 원자 사실 `lostDate` → 규칙 `OppLost`, `PriLost`(법리) |
| `beforeSenior` | 규칙 `EffectiveBefore w r`(인도일·주민등록일 < 기준일). 기준일은 `refDate`(경매 매수인이면 소멸하는 최선순위 권리 등기일) |
| `fixedDate`(Bool) | 원자 사실 날짜 `fixedDate` → 규칙 `PriorityBefore` |
| `claimFiled` | 가져오지 않음(아래) |
| `deposit`, `region` | 원자 사실 `deposit`, `site`(행정구역 15가지) + 평가 `overcrowded`(과밀억제권역). 시행령 각 호의 지역 구분(`Loc`)은 규칙 `LocIs`가 정한다 |
| `smallByCourt` | 규칙 `SmallTenant`(담보물권 취득일의 시행령 구간 × 지역 구분 상한). 기준표가 비는 구간·소재지와 상대방이 담보물권자가 아닌 경우에만 평가 `smallInGap` |
| `beforeAuction` | 규칙 `AuctionTimely`(대항요건을 갖춘 날 < 경매신청 등기일), `SmallTiming`(1989. 12. 30. 전 담보물권자에 대해서만 평가 `oldLawUntimed`로 갈음할 수 있다) |
| (없었음) | 평가 `abusive`(소액임차인 제도 악용), `leaseOver`(구 제3조의2 제1항 단서) |

평가적 원시 술어는 `residentialUse`, `lessorAuthorized`, `regPublic`, `sham`, `abusive`, `leaseOver`, `overcrowded`, `smallInGap`, `oldLawUntimed` 9개다.

## 가져오지 않은 옛 보정

- `given x`(판결문에 없는 요건을 다툼 없는 것으로 보아 `true`로 채움). 새 구조에서는 구절이 없으면 미증명이다.
- `calibrated`의 "법원의 소액 판단 우선"(`smallByCourt`를 계산값보다 앞세움).
- `calibrated`의 "우선변제권에도 `beforeSenior` 요구"(2001다66291에 맞춘 것). 순위는 상대방 권리 취득일과 견주는 `PriorityBefore`로만 정한다.
- 1984. 1. 1. ~ 6. 13. 담보물권을 첫 시행령 구간으로 보는 가정, 1989. 12. 30. ~ 1990. 2. 18. 담보물권을 K2로 보는 처리. 두 구간은 `tierOf = none`이고 법원 판단(`smallInGap`)을 받는다.
- 4등급 지역(서울·과밀·광역시·기타)을 모든 구간에 한꺼번에 쓰던 것. 구간마다 각 호가 나열한 시·지역이 달라 소재지를 사실로 받고 구간별로 가른다.
- `claimFiled`(배당요구). 이 법 조문에 없고(민사소송법 구 제605조, 민사집행법 제88조), 이 영역 판결들이 서로 다른 말을 한다(90다카315: 배당요구 없이도 부당이득 반환 청구 가능, 98다12379·2001다70702: 불가, 2013다27831: 스스로 경매를 신청하면 불필요). 배당요구로 결론이 갈린 쟁점은 `rule_gap`으로 남는다.

## 조문으로 확인하지 못한 점

1. legalize-kr 이력이 1판뿐이라 옛 조문 원문을 보지 못했다. 현행 법률·시행령 본문과 누적 부칙만 직접 읽었다. 시행령 기준표는 현행(제33254호)만 대조했고, K1~K11의 금액과 지역 구분은 `versions.md` §5와 `data/statutes`의 sha256 목록에 기댄다.
2. 제8조 제1항 후문(경매신청 등기 전 대항요건)이 1984~1989년 문언에도 있었는지. `versions.md`는 1989. 12. 30.부터라고 적었으나 원문으로 확인하지 못했다. 검토에서 `SmallTiming`으로 바꿨다: 인정하는 쪽은 언제나 `AuctionTimely`로 증명할 수 있고, 부정하는 쪽은 담보물권 취득일이 1989. 12. 30. 이후일 때만 `¬ AuctionTimely`로 증명된다(`not_smallPriority_of_not_timely`). 그 전 담보물권자에 대해서는 법원의 판단(`oldLawUntimed`)이 있어야 어느 쪽이든 정해진다.
3. 구 제3조의2 제1항 단서(1989. 12. 30. ~ 1999. 2. 28.)의 문언은 97다28407이 옮긴 것을 따랐다. 어느 날짜로 신·구법을 가르는지 부칙에 없어 배당요구의 종기(경락기일)로 갈랐다(`ProvisoOn`).
4. 확정일자와 상대방 권리의 등기가 같은 날인 경우. `PriorityBefore`는 임차인이 앞서지 않는다고 본다(`f < r`). 같은 순위인지는 조문·이 영역 판결로 확인하지 못했다.
5. 소액임차인의 상대방이 담보물권자가 아닌 경우(가압류채권자, 조세채권 등) 어느 구간을 쓰는지 부칙에 없다. 이때 `SmallTenant`는 법원의 판단(`smallInGap`)으로만 정해진다(검토 전에는 `rival = .secured`를 본문 요건에 넣어, 상대방이 담보물권자가 아니라는 사실 하나로 `¬ SmallPriority`가 증명되었다). "최선순위 담보물권 설정일 기준"은 부칙 문언이 아니어서 쓰지 않았고, 상대방 담보물권자의 취득일로 구간을 고른다.
6. 1995. 10. 19. 전 "직할시" 문언에서 광역시 군지역(1995년 편입)의 취급. `limit`가 `none`이다.
7. 과밀억제권역의 범위(수도권정비계획법 시행령 별표)와 그 변경은 규칙에 없다. 소재지가 과밀억제권역인지는 사실이 아니라 평가(`overcrowded`)로 받는다. 판결문이 시·구 이름만 적고 과밀억제권역인지 말하지 않으면, 두 경우의 상한이 갈리는 구간(2001. 9. 15. 이후)의 인천·경기 주택은 미증명이다. 상한이 같은 구간은 `locIs_incheon`·`locIs_gyeonggi`로 경우를 나눠 증명한다.
8. 경매 매수인에 대한 대항력의 기준일(소멸하는 최선순위 권리 등기일)은 조문이 아니라 법리(99다59306)다. 양수인에 대한 대항력에서 대항요건을 잃은 시점을 무엇과 견주는지(`OppLost`는 상대방의 권리 취득일)도 판결문의 일반론을 옮긴 것이다.

## 규칙에 없는 것(쟁점이 여기에 걸리면 `rule_gap`)

배당요구와 부당이득, 우선변제 금액(보증금 중 일정액·주택가액 2분의 1·안분), 가정공동생활 합산, 법인 임차인(제3조 제2항·제3항), 임차권등기명령·임대차등기(제3조의3·제3조의4), 금융기관 승계(제3조의2 제7항), 임차권 양도·전대와 간접점유, 직권말소 뒤 재등록의 소급효(2003다25461), 보증금 증액분의 대항(2010다12753), 대지만의 경매(2004다26133, 2012다45689), 신의칙·금반언(99마4307, 2016다248431), 법 시행 전 물권 취득자(제3379호 부칙 제2항 단서).

## 시범 3건

| 사건 | 권리 | 결과 | 전제 |
|---|---|---|---|
| 99다59306 | 대항력(경매 매수인) | `OppDefeated w` 증명 | 사실 5, 판단 1(1996. 5. 7. 전 주민등록에 공시 효력 없음) |
| 2013다27831 | 확정일자 우선변제(일반채권자) | `Priority w` 증명 | 사실 7, 판단 0. 대법원의 실제 쟁점(배당요구 불요)은 규칙 밖 |
| 2013다62223 | 소액임차인(근저당권자) | `SmallDefeated w` 증명 | 사실 7, 판단 1(제도 악용) |

증명 요령: 날짜 비교는 `by decide`, 기준표는 `smallTenant_intro … rfl (by decide)`, 부정은 `not_effective_of_registered_late`, `not_priority_of_not_effective`, `not_smallTenant_of_over` 등을 쓴다.

## 검토에서 고친 것 (규칙 검토자)

1. `Loc`(값 필드)에 과밀억제권역 해당 여부가 들어 있었다(`incheonOvercrowded`, `gyeonggiOvercrowded`). 사실 필드를 행정구역 `site : Option Site`로 바꾸고, 과밀억제권역은 평가 `overcrowded`, 지역 구분은 규칙 `LocIs`로 옮겼다.
2. `Premises.nonDwelling`이면 곧바로 `¬ Housing`이 되던 것을 고쳤다. 주거용 건물인지는 공부가 아니라 실제 용도로 정하므로, 주택으로 적혀 있지 않은 건물은 모두 평가 `residentialUse`로 받는다.
3. `SmallPriority`에서 `rival = .secured`를 뺐다(위 5). `SmallTenant`의 상한 비교는 상대방이 담보물권자일 때만 쓴다.
4. `SmallTiming`·`oldLawUntimed`를 더했다(위 2).
5. `PriLost`의 `l ≤ c`를 `l < c`로 바꿨다(종기 당일에 잃은 경우는 판결문으로 확인하지 못함).
6. `lostDate`는 임차인이 스스로 옮기거나 그만둔 날로 좁혔다. 2000다37012(제3자가 임의로 옮김)는 대항력이 유지된다고 했으므로, 그런 날짜를 넣으면 `OppLost`가 출처 판결과 반대 결론을 낸다.
7. `NoTitle`의 출처에 2012다93794를 더했다. 2007다38908·2012다45689는 임대권한이 있는 경우만 말하고, 없는 경우에 권리를 부정한 것은 2012다93794다.
8. `leaseOver`의 설명에서 "배당요구의 종기까지"를 뺐다(구 단서와 97다28407에 그 시점이 없다).

검토하고 그대로 둔 것: `ProvisoOn`의 기준일(배당요구 종기)은 부칙에 없는 설계자의 선택이다(위 3). `Priority`는 상대방이 양수인·경매 매수인이면 언제나 거짓이어서 `¬ Priority`가 상대방의 종류 하나로 증명된다. 우선변제권 쟁점의 상대방은 채권자여야 하므로 옮기는 사람과 검토자가 `rival`을 확인해야 한다. `Abuse`·`Sham`은 평가적 원시 술어 하나(`abusive`, `sham`)에 계약 체결 사실을 더한 것이다. 판례가 제반 사정을 종합해 판단한다고 하여 조문 구조로 더 나누지 못했다.

## 다툰 점 검토 (2026-12)

`Perfected`·`Opposable`·`Priority`와 `OppDefeated`는 날짜 요건과 사유 하나만 본다. 그래서 법원이 다툼 속에서 판단한 점이 목표에 없으면, 그 판단이 반대여도 같은 증명이 섰다.

- 다툰 점을 목표에 함께 적는 명제: `RegNotice`, `Noticed`(공시 효력), `MovedAgainstWill`(임차인 의사와 무관한 주민등록 이전), `w.lessorAuthorized`, `w.leaseOver`, `¬ w.denialBarred`(대항력 부인의 신의칙 위반). 다투지 않은 쟁점에는 요구하지 않는다. 기본 술어에 넣으면 다투지 않은 판결마다 전제가 필요해지므로 그렇게 하지 않았다.
- `AltPerfected`와 `altReport`: 외국인등록·거소신고가 주민등록에 갈음한다는 것(2014다218030)을 규칙으로 옮겼다. 전에는 이 다툰 성격 규정을 판단 전제 `∃ y, w.registered = some y`로 받았다. 인도·신고의 선후를 견주는 `Opposable`·`Priority`에는 아직 잇지 않았다.
- 조문 확인: 출입국관리법 제88조의2 제2항은 현행 파일로만 읽었다(2002년 신설은 2015다254507의 설명). 재외동포법 제9조는 전입신고 갈음을 말하지 않아 국내거소신고 부분은 판례에 기댄다.
- `DemandEstoppel`(2000다24078, 2016다248431): 배당요구를 믿은 경매 매수인에 대한 금반언을 `OppDefeated`의 갈래로 더했다. `Opposable`은 이 갈래를 빼지 않는다.
