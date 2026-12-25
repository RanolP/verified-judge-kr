# 1세대1주택: 새 규칙(`Rules.lean`) 설계 메모

`VerifiedJudgeKr/PIT/OneHouse/Rules.lean`, `docs/pit_onehouse/rules.json`. 사람 검토 전이다.
옛 `Statute.lean`의 `Other`, `addYears`와 이름이 겹치지 않게 `Holding`, `plusYears`로 지었다(같은 namespace).

## 결론 술어

- `OneHouse w` = `SubjectOk w ∧ Single w ∧ PeriodOk w` (본문 요건: 양도 자산, 양도일 현재 1주택, 보유·거주기간).
- `OneHouseExcused w` = `SubjectOk w ∧ Single w ∧ Excused w` (기간 제한의 단서로 비과세).
- 과세: `¬ OneHouse w`(본문 요건 불충족), `Luxury w`(고급주택 제외), `MixedExcluded w`(겸용주택의 주택 외 부분).
- 초과분 과세: `ExcessOnly w` = `OneHouse w ∧ HighPrice w`.
- 단서·제외 사유는 본문과 따로 둔다. `¬ OneHouse w`는 "단서도 없다"까지 말하지 않고, `OneHouse w`는 "고급주택이 아니다"까지 말하지 않는다(cit52의 `Denied`/`Excepted`와 같은 약속).
- 약한 목표(`weak_goals`): `Single w`, `PeriodOk w`, `Single w ∧ PeriodOk w`, `WholeHouse w`, `HighPrice w`, `WholeHouse w ∧ HighPrice w`. 법원이 그 요건만 판단한 쟁점(거주기간 통산, 다른 건물이 주택이 아님, 겸용주택 전부 주택, 고가주택 해당)에 쓴다.

## 옛 Bool·판단 입력이 바뀐 곳

| 옛 `Facts` 입력 | 새 구조 |
|---|---|
| `household : Bool` (1세대 요건, 법원 판단) | 자산마다 소유자(`Owner`: 본인·법률상 배우자·가족·세대 밖)를 사실로 적고 `InHousehold`가 정한다. 가족이 생계를 같이하는지는 평가 `coLiving`. |
| `subjectIsHouse : Bool` | `subject`(주택·조합원입주권·그 밖의 권리·토지)는 사실, `SubjectOk`는 규칙. 겸용주택은 면적(`dwellingArea`, `otherArea`)과 평가 `otherPurpose`로 `MixedExcluded`·`WholeHouse`. 토지는 평가 `appurtenant`. |
| `others[].dwellingStructure`, `usedAsDwelling` | 주택인지 다투어진 건물은 `kind := .building`으로 적고 평가 `dwelling`으로 받는다(2004두14960의 기준은 "구조·기능이 주거용에 적합하고 언제든지 주택으로 쓸 수 있는가"라는 평가라서 환원하지 않았다). 다투어지지 않은 주택은 `kind := .house`. |
| `others[].held : Option Bool` | 취득일·처분일(`acquired`, `disposed`)과 양도일에서 `heldAt`·`Counts`가 정한다. |
| `holdingMonths`, `residenceMonths` | 보유기간은 `acquired`·`transfer` 날짜에서 `HoldBy`가 계산한다(월수 입력 없음). 거주는 `resMonths`(사실). 값이 없으면 충족으로 보던 옛 처리는 없다: 사실이 없으면 증명되지 않는다. |
| `residenceArea : Bool` | `inResArea`(2002~2011 지역), `adjustedAtAcq`(2017~)로 나눔. 모두 소재지 사실. |
| `periodException : Bool` (단서 해당, 법원 판단) | 수용(`expropriated`)·해외이주(`emigrated` 날짜)·신축 단독주택(`selfBuilt`)은 사실, 부득이한 사유는 평가 `unavoidable`, 부령 사유(재건축 이사 등)는 평가 `ministryCase`. 규칙 `Excused`. |
| `highValue : Bool` | 가액·면적·시가표준액(사실)에서 `Luxury`(2002년까지)·`HighPrice`(2003년부터)가 정한다. |
| `entitlement.baseMet : Option Bool` | 기준일(`approval`)과 취득일에서 `RefDate`·`PeriodBy`가 정한다. |
| `special := .temporaryTwo {oneHouseBefore, rebuildOfOwn, movedIn, …}` | 신규 주택의 취득일·전입일·계약일·취득 경위(`How`)는 사실. `SoleAt`(취득 당시 다른 주택 없음), `TempWindow`(버전별 기간), `TempOk`는 규칙. |
| `special := .marriage d eachHadOne`, `.parentSupport d eachHadOne` | 혼인일·합가일과 상대방 주택의 경위(`.atMarriage`, `.atMerge`)는 사실, "각자 1주택"은 `OnlyOther`·`SoleAt`로 끌어낸다. 동거봉양 목적·나이 요건은 평가 `supportMerge`. |
| `special := .rural …`, `.other applies` | 평가 `specialApplies`(상속·공동상속·농어촌·귀농주택, 제156조의2·3). 판결문이 그 자산을 상속·귀농주택·입주권·분양권으로 인정한 때에만 문제된다(`SpecialOk`). |
| `landAfterExpropriation : Option Nat` | `takenOn`(수용일)과 양도일에서 `RemnantOk`. |
| (없음) 부칙 경과조치 | 평가 `transitional`. 날짜로 배제할 수 있는 곳은 규칙이 날짜 조건을 함께 둔다. |
| (없음) 제154조 제5항 단서(2021. 1. 1.~2022. 5. 9.) | 평가 `recountMet`. 문언("해당 2주택은 제외하되 …")을 원자 사실로 옮기지 못했다. |

평가적 원시 술어는 10개다: `unavoidable`, `ministryCase`, `transitional`, `recountMet`, `dwelling`, `coLiving`, `specialApplies`, `supportMerge`, `otherPurpose`, `appurtenant`.

## 가져오지 않은 옛 보정·처리

- `Other.counts`의 `entAlways`(양도 자산이 입주권이면 다른 입주권·분양권을 시기와 무관하게 주택으로 셈): 2010두13807에서 온 보정인데 조문 근거를 확인하지 못해 넣지 않았다. 그 판결의 쟁점은 규칙 공백으로 남을 수 있다.
- 귀농주택의 "최초로 양도하는 일반주택 = 비과세 요건을 갖춘 최초 양도"(2004두10869): 귀농 특례 자체를 형식화하지 않고 `specialApplies`로 받는다.
- `inForce`의 "표기도 양도일도 없으면 가능한 버전 모두에서 같은 결론이면 그 결론"(`candidates`/`agree`): 없다. 표기와 양도일이 모두 없으면 버전을 정하지 못하고 증명되지 않는다.
- 값이 없는 보유·거주기간을 충족으로 보는 처리, `periodException`이 있으면 `baseMet`을 무시하는 처리(후자는 2006두16397 법리로 `OneHouseExcused`가 대신한다).
- 3값 논리(`Option Bool`)와 `undetermined` 계산: 없다. 파기환송으로 결론이 없는 쟁점은 `court_undetermined` 미증명이다.

## 판례 법리로 넣은 것(`[법리]`, `rules.json`의 `doctrines`)

판결문에서 구절을 확인한 것만 넣었다: 구 시행규칙 제6조 제1항의 기간 내 주거 이전(91누9817 등), 다른 주택이 아파트여도 1년(95누10723), 재건축 신축 주택은 다른 주택의 취득이 아님(2007두8973), 신·구주택 기간 통산(92누5713·92누8781·93누12718), 조합원 분양권을 주택으로 봄과 기준 시점(90누10346·93누17324·98두3051, 2004두9456·2007두10501, 2006두16397), 부득이한 사유는 거주 사실 불문(96누9935 등), 5년 보유는 양도 당시 유일한 주택이면 충분(93누3011), 법률상 배우자(2016두35083), 양도 당시 기준 고급주택(2000두10465), 양도일 기준 거주요건(2008두2736).

## 조문으로 확인하지 못한 점

legalize-kr 저장소의 git 이력이 한 커밋뿐이라 옛 조문 원문을 직접 볼 수 없었다. 연혁·부칙은 `versions.md`(검증본)의 인용과 판결문이 옮긴 조문 문장에 기댔다.

- 구 시행규칙 제6조 제1항의 "아파트의 경우 6월"이 양도하는 종전 주택이 아파트인 경우인지: 95누10723(신규 주택이 아파트여도 1년)만 확인했다. 규칙은 종전 주택(`w.apartment`)이 아파트면 6월로 두었다. 구 시행규칙의 부칙(기간 변경의 적용례)도 읽지 못해 양도일로 갈랐다.
- 1995. 1. 1.~5. 2. 양도분의 일시적 2주택 기간(규칙 제72조 제1항 시행 전): 1년으로 두었다.
- 고급주택(구 시행령 제15조 제5항, 제156조): 요건의 결합 구조(시가표준액 ∧ 면적 ∧ 가액)는 `versions.md` 요약에 따랐다. 시설 기준(엘리베이터·수영장)과 1989년 이전 기준은 옮기지 않았다. 영 제17825호 부칙 제20조는 다루지 않았다.
- 구 시행령 시기의 해외이주 예외, 1981. 1. 1. 전 요건, 1982. 2. 17. 전 일시적 2주택 기간: 옮기지 않았다(그 시기 양도는 규칙이 요건 불충족으로 읽으므로 쓰지 말 것).
- 배우자 없는 단독세대 요건(구 시행령 제15조 제2항, 제154조 제2항, 영 제152조의3: 30세, 소득 등): 옮기지 않았다. 양도자 자신의 세대 구성은 전제되어 있다.
- 부수토지 배율(5배·10배·3배), 부수토지 1년 소유(91누5693), 분할양도(구 시행규칙 제6조 제2항, 97누19199), 다가구주택, 같은 날 2주택 양도, 상속주택·농어촌주택·장기임대주택 특례, 제156조의2·3: 옮기지 않았다(`appurtenant`, `specialApplies` 평가로만 받는다).
- 1999년 취득 주택 1년 보유 특례(구 제155조 제17항)는 제1호(계약·계약금)만 옮겼다. 제2호(자기 건설)는 없다.
- 동거봉양 합가의 나이 요건, 1997~1999년 혼인·동거봉양 단서: 옮기지 않았다(`supportMerge`).
- 보유기간은 `취득일 + n년 ≤ 양도일`로 계산한다(초일 산입 여부에 따른 하루 차이는 반영하지 않았다).

## 번역자가 알아둘 것

- `w.others = [{ … }]`처럼 `Holding` 값을 통째로 적으면 적지 않은 필드(`disposed := none`, `how := .unstated`, `contract := none` 등)도 "판결문에 그런 인정이 없다"는 주장이 된다. 판결문이 정하지 않은 사실이 결론을 좌우하면 `∃`로 열어 둔다.
- `w.rebuilt = false`는 취득 경위(매수·분양 등)를 말하는 구절이 있을 때만 적는다. 없으면 `HoldBy`·`Res`의 부정을 증명할 수 없다.
- 버전은 `decreeBefore`·`lawBefore`(참조조문·본문의 "제n호로 개정되기 전의 것")와 `transfer`로 정한다. 표기가 없으면 `src: "whole"`로 `= none`을 적는다. `transfer`도 판결문 전체에 없으면 `= none`으로 적을 수 있다.
- 시범 3건: 95누10150(보유 3년 미달 → `¬ OneHouse`), 94누7911(일시적 2주택 주거 이전 없음 → `¬ OneHouse`), 98두3051(조합원 지위, 5년 보유, 다른 주택 없음 → `OneHouse`).

## 검토자가 고친 것 (규칙 검토)

조문(현행 `시행령.md` 제154조·제155조·제156조, `versions.md`의 인용)과 `[법리]` 출처 판결문 31건을 대조했다. `[법리]`로 적힌 것은 모두 출처 판결문에서 구절을 확인했다(지운 법리 없음).

- `TempOk`, `MarriageOk`, `MergeOk`에 `Earlier`를 더했다. 문언은 "1주택을 소유한 1세대가 **그 주택을 양도하기 전에** 다른 주택을 취득", "1주택을 보유하는 자가 … 혼인함으로써"이므로 양도 주택이 신규 주택 취득일(혼인일·합가일)에 이미 가진 주택이어야 한다. 전에는 나중에 산 주택을 먼저 팔아도 특례가 성립했다.
- `MergeOk`: 영 제16664호~제17751호(2000. 1. 1.~2002. 9. 30.) 구간에 "보유 3년 이상 주택에 한함"을 넣었다(`versions.md` C-3: 제4항·제5항 모두 영 제17751호에서 괄호 삭제). `MarriageOk`의 3년 보유는 `HoldBy`로 바꿨다(재건축 통산과 맞춤).
- `Gap`: 1년 경과 요건의 면제는 제154조 제1항 제3호 전체(1년 이상 거주 ∧ 부득이한 사유)다. `w.unavoidable`만 받던 것을 `Res w 12 ∧ w.unavoidable`로, 수용은 `beforeNotice`와 함께 받게 했다. 종전 주택 취득일은 `HoldBy w a 1`(재건축 통산)로 본다.
- `Excused`: 수용은 영 제19327호(2006. 2. 9.)부터 "사업인정 고시일 전에 취득한 주택"에 한한다. 사실 필드 `beforeNotice`를 더했다(부칙 제30조 제1항은 `transitional`).
- `TempWindow`: 영 제30395호의 기존 임차인 단서를 문언대로 고쳤다(임대차 종료일이 취득일부터 1년 뒤일 때만, 2년을 넘으면 2년까지). 1977. 4. 20.~1982. 2. 16. 양도분의 1년(규칙 제1251호)을 더했다(그 구간이 비면 `PeriodBy`가 다루는 1981~1982년 양도에서 특례 불성립이 증명되어 버린다).
- `PeriodBy` 영 제10120호 구간: 다른 구간과 같이 거주 요건에 소유 중 거주(`HoldByMonths w e 6`)를 붙였다. 이 "취득일 이후의 거주" 요건은 95누10150의 법리이므로 `[법리]`로 표시하고 `doctrines.residence_while_owned`에 넣었다. `resMonths`의 뜻도 "소유한 동안(취득일 이후)의 거주"로 고쳤다.
- 단독주택: `apartment = false`를 단독주택으로 읽던 곳(구 시행령 제15조 제1항 제1호 신축 단독주택, 고급주택의 단독주택 기준)을 사실 필드 `detached`로 바꿨다. 아파트가 아니라고 단독주택은 아니다. 고급주택의 공동주택 기준은 아파트만 옮긴 것으로 적었다.
- `acquired`·`transfer`: 취득·양도시기 자체가 쟁점이어서 법원이 법령을 적용해 정한 날은 인정사실이 아니라 `Assessments`에 적도록 필드 설명을 고쳤다(이 파일에는 취득·양도시기를 정하는 규칙이 없다). 95누10150의 취득일(등기접수일)을 그렇게 옮겼다.
- `RemnantOk` 주석: 2013두12782가 든 근거는 시행규칙 제72조 제2항이고, 시행령 단서 제2호 (가)목을 든 원심 이유는 적절하지 않다고 했다. 논리는 그대로 두었다. 영 제16664호 전 양도분의 기한은 **미확인**(제한 없이 둠).
- `HoldBy` 주석: 92누5713·92누8781이 말한 것은 거주기간 통산이다. 보유기간 통산을 영 제13194호 전에도 적용하는 것은 그 귀결로 둔 것임을 적었다.
- `How.rebuiltOwn`: 기존 주택을 헐고 그 자리에 지은 주택(98두13508)도 포함한다고 적었다. `Owner.outsider`의 설명을 사실(법률상 배우자도 가족도 아닌 사람)로 바꿨다. `bothAdjusted`에 공고일 이전 취득·계약 괄호를 옮기지 않았다고 적었다.
- `rules.json`: `rule_predicates`에 `HoldByMonths`, `Earlier`. `goals.taxable`에 `¬ OneHouse w ∧ ¬ OneHouseExcused w`(법원이 단서도 배척한 쟁점에 쓰는 더 강한 목표; 약한 목표가 아니다).

남은 문제(고치지 않음):

- 1981. 1. 1. 전 양도분은 `PeriodBy`에 구간이 없어 `¬ PeriodOk`가 증명된다. 그 시기 판결은 `rule_gap` 미증명으로 둔다.
- 1995년 양도분의 일시적 2주택(영 제14467호 제155조 제1항 "주거이전을 목적으로")에 주거 이전 요건이 붙는지 확인하지 못했다. 규칙은 붙이지 않았다.
- 구 시행규칙 제6조 제1항 "아파트의 경우 6월"은 종전 주택 기준으로 읽었다(95누10723·94누7911: 신규 주택이 아파트·종전 주택이 단독주택인 사안에서 1년). 원문 미확인.
- `specialApplies`, `transitional`은 넓은 평가 술어다. 이것만으로 닫히는 증명은 사람이 따로 본다.

## 2026-12-25 독립 검토 뒤

판정 전체는 `docs/independent_review_gift45_pit98_nts55_inh13.md`.

- 다른 자산의 `kind`가 다툼이면(2009두6537: 양도 당시 분양받을 권리인지 주택인지) 인정사실에서는 `∃ k`로 열고 판단 전제로 정한다.
