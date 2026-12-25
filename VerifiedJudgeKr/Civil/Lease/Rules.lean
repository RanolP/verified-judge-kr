import VerifiedJudgeKr.Basic

/-!
# 주택임대차보호법 제3조·제3조의2·제8조: 대항력, 확정일자 우선변제권, 소액임차인 최우선변제권 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/주택임대차보호법/`의 `index.tsv`와
`docs/lease3/rules.json`, 개정 이력은 `docs/lease3/versions.md`에 있다. 각 정의 옆에 조문 위치와 공포번호를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 보증금, 소재지(행정구역), 상대방의 종류 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/lease3/rules.json`의 `evaluative` 목록): 원자 사실로 풀지 못한
   판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고 출처 판결을
   `docs/lease3/rules.json`의 `doctrines`에 적는다.

결론 술어는 권리마다 셋씩이다.

* 요건 충족: `OppRequisites`(제3조 제1항), `PriRequisites`(제3조의2 제2항), `SmallRequisites`(제8조 제1항).
  조문 문언의 요건만 담는다. 막는 사유가 있어도 참일 수 있다.
* 주장할 수 있음: `Opposable`, `Priority`, `SmallPriority`. 요건 충족에 더해 막는 사유가 없어야 한다.
* 권리를 막는 사유: `OppDefeated`, `PriDefeated`, `SmallDefeated`. 법률의 단서와 판례 법리(통정허위표시,
  공시방법으로서 효력이 없는 주민등록, 대항요건의 상실, 금반언 등)를 담는다.

이런 사유가 "없다"는 것은 판결문에 문장이 없는 한 전제할 수 없다. 그래서 법원이 권리를 인정했지만 막는 사유가
없었다고 말하지 않은 쟁점은 요건 충족을 목표로 삼는다(법원의 결론보다 약한 목표, `rules.json`의 `weak_goals`).
요건이 빠져 부정한 쟁점은 `¬ Opposable` 등을, 막는 사유로 부정한 쟁점은 `…Defeated`를 증명한다. 사람 검토 전이다.

날짜를 묶는 변수는 `Nat`으로 적었다(`Date`는 `Nat`의 줄임이지만 `omega`가 `Date` 그대로는 읽지 못한다).
날짜 비교는 `by decide`·`by omega`나 아래 보조 정리로 증명한다.

다루지 않는 것: 배당요구(민사소송법·민사집행법), 우선변제받는 금액(보증금 중 일정액, 주택가액 2분의 1 한도),
가정공동생활 임차인의 합산(시행령 제10조 제4항), 법인 임차인(법 제3조 제2항·제3항), 임차권등기(법 제3조의3·제3조의4),
금융기관의 우선변제권 승계(법 제3조의2 제7항~제9항), 임차권의 양도·전대.
-/

namespace VJK.Civil.Lease

/-! ## 원자 사실의 어휘 -/

/-- 임대차 목적물이 판결문에 어떻게 적혀 있는가(사실). 법 제2조의 "주거용 건물"인지는 `Housing`이 정한다.
주택으로 적혀 있지 않은 건물(`mixed`, `nonDwelling`)이 주거용 건물인지는 이 값으로 정하지 않고 평가(`residentialUse`)로 받는다. -/
inductive Premises
  /-- 주택, 아파트, 다세대·다가구주택, 주택의 방 등 주거용 건물(또는 그 일부)로 적혀 있다. -/
  | dwelling
  /-- 주거와 주거 아닌 용도(점포, 사무실 등)를 함께 쓰는 건물로 적혀 있다. -/
  | mixed
  /-- 점포, 사무실, 공장, 여관 등으로 적혀 있다(공부상 용도나 건물의 이름이 주거용이 아니다). -/
  | nonDwelling
  deriving Repr, DecidableEq

/-- 임대인이 임대차계약 당시 그 주택의 소유자였는가(사실). -/
inductive Lessor
  | owner
  /-- 소유자가 아니다(매수인, 명의신탁자, 신탁의 위탁자, 전대인 등). 임대권한이 있는지는 평가다. -/
  | nonOwner
  deriving Repr, DecidableEq

/-- 임차인이 권리를 주장하는 상대방의 종류(사실). -/
inductive Rival
  /-- 임차주택의 양수인(매매·증여·교환 등으로 소유권을 취득한 사람). `rivalDate`는 소유권 취득일. -/
  | transferee
  /-- 경매·공매의 매수인(경락인, 낙찰자). `seniorDate`는 그 매각으로 소멸하는 최선순위 권리의 등기일. -/
  | auctionBuyer
  /-- 담보물권자(저당권자, 근저당권자, 전세권자, 담보가등기권자). `rivalDate`는 담보물권 취득(등기)일. -/
  | secured
  /-- 등기·등록된 그 밖의 권리자(가압류·압류채권자, 조세채권자 등). `rivalDate`는 그 권리의 순위 기준일. -/
  | creditor
  /-- 순위 기준일이 없는 일반채권자. -/
  | unsecured
  deriving Repr, DecidableEq

/-- 주택 소재지(사실, 기준 시점의 행정구역). 판결문에 적힌 시·도, 시·군 이름만 옮긴다.
「수도권정비계획법」의 과밀억제권역에 드는지는 여기에 넣지 않는다(평가 `overcrowded`). -/
inductive Site
  /-- 서울특별시. -/
  | seoul
  /-- 인천광역시(직할시)의 군 아닌 지역. -/
  | incheon
  /-- 인천 아닌 광역시(직할시)의 군 아닌 지역. 그 시가 기준 시점에 광역시(직할시)였어야 한다. -/
  | metro
  /-- 광역시의 군지역(인천 포함). -/
  | metroCounty
  /-- 경기도의 시·군 가운데 아래에 따로 적지 않은 곳. -/
  | gyeonggi
  | sejong
  | ansan
  | yongin
  | gimpo
  /-- 경기도 광주시. -/
  | gwangjuSi
  | hwaseong
  | paju
  | icheon
  | pyeongtaek
  /-- 그 밖의 지역. -/
  | other
  deriving Repr, DecidableEq

/-- 시행령 제11조(구 제4조, 구 제3조 제1항) 각 호가 가르는 지역 구분. 사실이 아니라 `LocIs`가 소재지(`Site`)와
과밀억제권역 해당 여부(`overcrowded`)에서 정한다. -/
inductive Loc
  /-- 서울특별시. -/
  | seoul
  /-- 인천광역시(군지역 제외) 가운데 과밀억제권역에 든 곳. -/
  | incheonOvercrowded
  /-- 인천광역시 가운데 과밀억제권역에도 군지역에도 들지 않는 곳. -/
  | incheonOther
  /-- 인천 아닌 광역시(직할시)의 군 아닌 지역. -/
  | metro
  /-- 광역시의 군지역(인천 포함). -/
  | metroCounty
  /-- 경기도 가운데 과밀억제권역에 든 곳. -/
  | gyeonggiOvercrowded
  | sejong
  | ansan
  | yongin
  | gimpo
  /-- 경기도 광주시. -/
  | gwangjuSi
  | hwaseong
  | paju
  | icheon
  | pyeongtaek
  /-- 그 밖의 지역. -/
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다.
`Option` 필드의 `none`은 "그런 일이 없었다"는 뜻이다. `= none`을 인정사실로 적으려면 없었다고 말하는 구절이 있어야 한다. -/
structure World where
  -- 임대차
  -- 임차인이 임대인과 임대차계약을 맺었다(계약의 외형이 있다). 통정허위표시인지는 `sham`.
  leased : Bool
  premises : Premises
  lessor : Lessor
  -- 임대차보증금(원). 증액·감액이 있으면 그 쟁점에서 문제된 시점의 보증금.
  deposit : Option Nat
  -- 주택 소재지(행정구역).
  site : Option Site
  -- 대항요건(법 제3조 제1항)
  -- 임차인이 주택을 인도받은(입주한) 날. 그 쟁점에서 임차인이 내세우는 점유의 시작일.
  delivered : Option Date
  -- 주민등록(전입신고)을 마친 날. 다시 전입했으면 다시 전입한 날.
  -- [법리] 임차인 본인뿐 아니라 배우자·자녀 등 가족의 주민등록을 포함한다(87다카3093).
  registered : Option Date
  -- 위 인도·주민등록을 갖춘 뒤 임차인이 스스로 주민등록을 옮기거나 점유를 그만둔 날.
  -- 제3자가 임차인의 의사와 무관하게 주민등록을 옮긴 것(2000다37012)과 직권말소(2003다25461)는 여기에 넣지 않는다.
  lostDate : Option Date
  -- 임차인 본인이나 동거 가족이 외국인등록·체류지 변경신고(출입국관리법), 국내거소신고·거소이전신고
  -- (재외동포의 출입국과 법적 지위에 관한 법률)를 한 날.
  altReport : Option Date
  -- 주민등록이 다른 곳으로 옮겨진 날(임차인 스스로 옮긴 것인지는 묻지 않는 사실).
  movedDate : Option Date
  -- 임대차계약증서에 확정일자를 받은 날(법 제3조의2 제2항).
  fixedDate : Option Date
  -- 상대방
  rival : Rival
  -- 상대방의 권리 취득일(`Rival`의 설명을 본다). 경매 매수인이면 소유권 취득일(대금 납부일).
  rivalDate : Option Date
  -- 상대방의 취득이 가등기에 기한 본등기이면 그 가등기일.
  provisionalDate : Option Date
  -- 그 경매·공매로 소멸하는 최선순위 권리(저당권, 가압류, 압류 등)의 등기일.
  seniorDate : Option Date
  -- 주택에 대한 경매신청의 등기(경매개시결정 기입등기)일(법 제8조 제1항 후단).
  auctionReg : Option Date
  -- 배당요구의 종기(2002. 7. 1. 전 민사소송법 절차에서는 경락기일).
  demandCutoff : Option Date
  -- 평가적 원시 술어
  -- [평가] 주택으로 적혀 있지 않은 건물(겸용 건물, 공부상 비주거용 건물)이 실제로는 주거용 건물이다(법 제2조).
  residentialUse : Prop
  -- [평가][법리] 소유자 아닌 임대인에게 적법한 임대권한이 있다(2007다38908, 2012다45689, 2012다93794).
  lessorAuthorized : Prop
  -- [평가][법리] 날짜 d에 그 주민등록이 이 임대차를 공시하는 효력이 있다(제3자가 그 주민등록으로 임차인이
  -- 그 주택에 임차권에 기해 주소를 가진 것으로 인식할 수 있다. 2000다1549, 99다59306, 2000다8069).
  regPublic : Date → Prop
  -- [평가][법리] 임대차계약이 통정허위표시다(실제로 사용·수익할 목적 없이 임대차의 외관만 만들었다. 2000다24184).
  sham : Prop
  -- [평가][법리] 임대차계약의 주된 목적이 주택의 사용·수익이 아니라 소액임차인으로 보호받아 선순위 담보권자보다
  -- 먼저 채권을 회수하는 등 부당한 이득을 얻는 데 있다(2001다14733, 2013다62223).
  abusive : Prop
  -- [평가] 우선변제를 청구할 때 임대차가 종료되어 있다(구 법 제3조의2 제1항 단서. 97다28407).
  leaseOver : Prop
  -- [평가] 주택 소재지가 「수도권정비계획법」에 따른 과밀억제권역에 든다(시행령 제11조 각 호, 구 제4조 각 호).
  -- 서울특별시는 이 술어 없이 규칙이 정한다. 인천광역시와 경기도의 시·군에서만 쓰인다.
  overcrowded : Prop
  -- [평가] 이 파일의 기준표로 정하지 못하는 경우(`limitAt`이 `none`인 구간·소재지, 상대방이 담보물권자가 아닌 경우)에
  -- 임차인이 우선변제를 받을 임차인의 범위에 든다.
  smallInGap : Prop
  -- [평가] 1989. 12. 30. 전에 담보물권을 취득한 자와의 관계에서(법률 제4188호 부칙 제3항: 종전의 규정),
  -- 경매신청의 등기 전에 대항요건을 갖추지 않았어도 종전 제8조의 우선변제권이 있다.
  -- 종전(법률 제3682호) 제8조 제1항에 후문이 있었는지 조문 원문으로 확인하지 못해 법원의 판단으로만 받는다.
  oldLawUntimed : Prop
  -- [평가] 주민등록이 임차인의 의사에 의하지 않고, 임차인에게 책임을 물을 사유도 없이 옮겨졌다(2000다37012).
  againstWill : Prop
  -- [평가] 임차인이 경매절차의 권리신고·배당요구로 매수인에게 보증금을 인수하지 않는다는 믿음을 주고,
  -- 매각 뒤에 이와 어긋나게 대항력을 주장한다(입장 변경을 정당화할 특별한 사정이 없다).
  buyerReliedOnDemand : Prop
  -- [평가] 상대방이 대항력이 없다고 주장하는 것이 신의칙에 어긋나거나 상대방에게 그 흠을 주장할 보호가치가 없다
  -- (민법 제2조. 99다59306, 89다카18648은 임차인이 있음을 알았다는 사정만으로는 아니라고 했다).
  denialBarred : Prop

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  leased := true
  premises := .dwelling
  lessor := .owner
  deposit := none
  site := none
  delivered := none
  registered := none
  lostDate := none
  altReport := none
  movedDate := none
  fixedDate := none
  rival := .transferee
  rivalDate := none
  provisionalDate := none
  seniorDate := none
  auctionReg := none
  demandCutoff := none
  residentialUse := True
  lessorAuthorized := True
  regPublic := fun _ => True
  sham := False
  abusive := False
  leaseOver := True
  overcrowded := False
  smallInGap := False
  oldLawUntimed := False
  againstWill := False
  buyerReliedOnDemand := False
  denialBarred := False

/-! ## 적용 범위: 법 제2조 -/

/-- 법 제2조: 주거용 건물의 전부 또는 일부의 임대차다. 일부가 주거 외의 목적으로 쓰여도 같다(후문).
주택으로 적혀 있지 않은 건물(겸용, 공부상 비주거용)이 주거용 건물인지는 평가(`residentialUse`)다. -/
def Housing (w : World) : Prop :=
  w.premises = .dwelling ∨ (w.premises ≠ .dwelling ∧ w.residentialUse)

/-- 이 법이 적용되는 임대차다(법 제2조, 제3조 제1항 "임대차"). -/
def LeaseCovered (w : World) : Prop :=
  w.leased = true ∧ Housing w

/-! ## 대항력: 법 제3조 제1항 (법률 제3379호 1981. 3. 5. 시행, 문언은 제8923호까지 같은 뜻) -/

/-- 날짜 `d`까지 주택의 인도와 주민등록을 모두 마쳤다(제3조 제1항 전문의 요건). -/
def RequisitesBy (w : World) (d : Nat) : Prop :=
  ∃ x y : Nat, w.delivered = some x ∧ w.registered = some y ∧ x ≤ d ∧ y ≤ d

/-- 대항요건을 갖췄다(언제인지는 묻지 않는다). -/
def Perfected (w : World) : Prop := ∃ d : Nat, RequisitesBy w d

/-- 제3조 제1항: 인도와 주민등록을 마친 "그 다음 날부터" 제3자에 대하여 효력이 생긴다.
`r`일에 권리를 취득한 제3자에게 효력이 있으려면 `r` 전날까지 요건을 갖췄어야 한다.
[법리] 다음 날 오전 0시부터 효력이 생기므로 요건을 갖춘 다음 날 등기된 권리보다 앞선다(99다9981). -/
def EffectiveBefore (w : World) (r : Nat) : Prop :=
  ∃ d : Nat, d < r ∧ RequisitesBy w d

/-- 대항력을 견줄 기준일. 양수인·담보물권자·그 밖의 권리자에게는 그 권리 취득일이다.
[법리] 경매 매수인에게는 매각으로 소멸하는 최선순위 권리의 등기일이다. 그보다 뒤에 대항력을 갖춘 임차권은
함께 소멸하고 매수인은 제3조의 양수인이 아니다(99다59306. 법 제3조의5 단서의 "대항력이 있는 임차권"). -/
def refDate (w : World) : Option Date :=
  match w.rival with
  | .auctionBuyer => w.seniorDate
  | _ => w.rivalDate

/-- 상대방의 물권 취득이 1981. 3. 5. 전 가등기에 기한 본등기가 아니다. 본등기의 순위는 가등기일이므로
그런 상대방은 법 시행 전에 물권을 취득한 제3자다(83다카2131). 본등기로 취득할 수 있는 양수인·담보물권자에게만 묻는다. -/
def NotPreActProvisional (w : World) : Prop :=
  (w.rival = .transferee ∨ w.rival = .secured) → ∀ p : Nat, w.provisionalDate = some p → 19810305 ≤ p

theorem notPreAct_of_auctionBuyer (w : World) (h : w.rival = .auctionBuyer) : NotPreActProvisional w := by
  intro hk; rw [h] at hk; rcases hk with hk | hk <;> cases hk

/-! ## 권리를 막는 사유 (법리) -/

/-- [법리] 통정허위표시인 임대차계약은 무효이고 이 법의 보호를 받지 못한다(2000다24184. 민법 제108조). -/
def Sham (w : World) : Prop := w.leased = true ∧ w.sham

/-- [법리] 이 법이 적용되는 임대차는 소유자인 임대인 또는 적법한 임대권한을 가진 임대인과 맺은 것이다
(2007다38908, 2012다45689). 소유자 아닌 임대인에게 적법한 임대권한이 없으면 대항력·우선변제권을 얻지 못한다
(2012다93794: 매각대금을 내지 않은 최고가매수신고인에게서 임차한 사람). -/
def NoTitle (w : World) : Prop := w.lessor = .nonOwner ∧ ¬ w.lessorAuthorized

/-- [법리] `r`일 전의 어느 날에도 주민등록이 그 임대차를 공시하는 효력이 없었다
(2000다1549, 99다59306, 2000다8069, 89다카18648). -/
def NoNoticeBefore (w : World) (r : Nat) : Prop := ∀ d : Nat, d < r → ¬ w.regPublic d

/-- [법리] 대항요건은 대항력을 유지하기 위해서도 계속 있어야 한다(2000다37012, 2003다25461).
상대방이 권리를 취득하기 전에 임차인이 스스로 주민등록을 옮기거나 점유를 그만두었다(`lostDate`의 설명을 본다). -/
def OppLost (w : World) : Prop :=
  ∃ l r : Nat, w.lostDate = some l ∧ w.rivalDate = some r ∧ l < r

/-- [법리] 배당요구를 믿고 매수한 경매 매수인에게 뒤에 대항력을 주장하는 것은 금반언·신의칙(민법 제2조)에
어긋나 허용되지 않는다(2000다24078, 2016다248431). -/
def DemandEstoppel (w : World) : Prop := w.rival = .auctionBuyer ∧ w.buyerReliedOnDemand

/-- 대항력을 막는 사유가 있다. -/
def OppDefeated (w : World) : Prop :=
  Sham w ∨ NoTitle w ∨ (∃ r : Nat, refDate w = some r ∧ NoNoticeBefore w r) ∨ OppLost w ∨ DemandEstoppel w

/-! ## 대항력의 요건과 주장 -/

/-- 제3조 제1항의 요건 충족: 그 상대방의 기준일 전에 대항요건을 갖췄다. 막는 사유는 보지 않는다.
법률 제3379호 부칙 제2항 단서: 법 시행(1981. 3. 5.) 전에 물권을 취득한 제3자에게는 효력이 없다. -/
def OppRequisites (w : World) : Prop :=
  LeaseCovered w ∧ ∃ r : Nat, refDate w = some r ∧ EffectiveBefore w r ∧
    (w.rival = .creditor ∨ w.rival = .unsecured ∨ 19810305 ≤ r) ∧ NotPreActProvisional w

/-- 임차인이 그 상대방에게 임대차의 효력을 주장할 수 있다: 요건을 갖췄고 대항력을 막는 사유가 없다.
[법리] 신의칙·금반언 위반은 당사자의 주장이 없어도 법원이 직권으로 판단할 수 있다(88다카17181, 2023다214993).
그래서 상대방이 주장했는지를 조건으로 두지 않는다. 막는 사유는 `OppDefeated`가 담은 것까지다. -/
def Opposable (w : World) : Prop := OppRequisites w ∧ ¬ OppDefeated w

/-! ## 다툰 점을 드러내는 명제

`Perfected`·`OppRequisites`·`PriRequisites`는 날짜 요건만 본다. 법원이 아래 점을 다툼 속에서 판단한 쟁점은
목표에 그 명제를 함께 적는다. 다투지 않은 쟁점에는 요구하지 않는다. -/

/-- [법리] 주민등록이 임대차의 공시방법으로 유효하다(2000다1549, 99다59306). -/
def RegNotice (w : World) : Prop := ∃ y : Nat, w.registered = some y ∧ w.regPublic y

/-- [법리] 상대방의 기준일 전에 주민등록에 공시 효력이 있었다. -/
def Noticed (w : World) : Prop := ∃ r : Nat, refDate w = some r ∧ ∃ d : Nat, d < r ∧ w.regPublic d

/-- [법리] 주민등록이 옮겨졌어도 임차인의 의사와 책임 없이 옮겨진 것이면 대항력이 유지된다(2000다37012). -/
def MovedAgainstWill (w : World) : Prop := (∃ m : Nat, w.movedDate = some m) ∧ w.againstWill

/-- [조문·법리] 외국인등록·체류지 변경신고(출입국관리법 제88조의2 제2항)와 국내거소신고·거소이전신고는,
동거 가족이 한 것을 포함해, 제3조 제1항의 주민등록과 같은 효력이 있다(2014다218030, 2015다14136).
* 제88조의2 제2항은 법률 제6745호(2002. 12. 5. 공포, 2003. 3. 6. 시행)가 신설했다. 부칙에는 시행일만 있다.
  그래서 신고일이 2003. 3. 6. 이후인 경우만 말한다. 그 전에 한 신고가 시행일부터 효력을 갖는지는 정하지 않았다.
* 외국국적동포의 국내거소신고는 재외동포법 제10조 제4항(법률 제6015호, 1999. 12. 3. 시행)이 외국인등록으로
  보아 제88조의2 제2항에 닿는다.
* 재외국민의 국내거소신고에는 이를 정한 조문이 없다(재외동포법 제9조는 증명서를 갈음할 뿐이고 제10조 제4항은
  외국국적동포만 말한다). 같은 효력은 법원의 유추적용이다(2015다254507). -/
def AltPerfected (w : World) : Prop :=
  ∃ x y : Nat, w.delivered = some x ∧ w.altReport = some y ∧ 20030306 ≤ y

/-! ## 확정일자 우선변제권: 법 제3조의2 제2항 (법률 제4188호 1989. 12. 30. 신설 당시 제1항, 제5641호부터 제2항) -/

/-- 임차인의 우선변제권이 `r`일에 취득된 권리보다 앞선다: `r` 전날까지 대항요건을 갖추고 `r` 전에 확정일자를 받았다.
[법리] 확정일자를 대항요건과 같은 날 또는 그 전에 갖췄으면 우선변제권은 대항요건을 갖춘 다음 날을 기준으로
생긴다(97다22393, 98다26002). 확정일자와 상대방 권리의 등기가 같은 날이면 앞선다고 보지 않는다. -/
def PriorityBefore (w : World) (r : Nat) : Prop :=
  EffectiveBefore w r ∧ ∃ f : Nat, w.fixedDate = some f ∧ f < r

/-- [법리] 인도와 주민등록은 우선변제권 취득 때뿐 아니라 배당요구의 종기(구법: 경락기일)까지 계속 있어야 한다
(2007다17475, 2000다61466). 그 종기가 되기 전에 임차인이 스스로 주민등록을 옮기거나 점유를 그만두었다.
종기 당일에 잃은 경우는 판결문으로 확인하지 못해 넣지 않는다. -/
def PriLost (w : World) : Prop :=
  ∃ l c : Nat, w.lostDate = some l ∧ w.demandCutoff = some c ∧ l < c

/-- 구 법 제3조의2 제1항 단서가 적용되는 시기(법률 제4188호 1989. 12. 30. 시행 ~ 제5641호 1999. 3. 1. 시행 전).
어느 날짜로 가르는지 부칙에 없어 배당요구의 종기(경락기일)로 가른다. -/
def ProvisoOn (w : World) : Prop :=
  ∃ c : Nat, w.demandCutoff = some c ∧ 19891230 ≤ c ∧ c < 19990301

/-- 구 법 제3조의2 제1항 단서(제8조 제2항이 준용): 임차인이 주택의 양수인에게 대항할 수 있으면 임대차가
종료된 뒤가 아니면 우선변제를 청구하지 못한다(97다28407이 옮긴 문언). -/
def TermBar (w : World) : Prop :=
  ProvisoOn w ∧ (∃ s : Nat, w.seniorDate = some s ∧ EffectiveBefore w s) ∧ ¬ w.leaseOver

/-- 확정일자 우선변제권을 막는 사유가 있다. -/
def PriDefeated (w : World) : Prop :=
  Sham w ∨ NoTitle w ∨ (∃ r : Nat, w.rivalDate = some r ∧ NoNoticeBefore w r) ∨ PriLost w ∨ TermBar w

/-- 제3조의2 제2항의 요건 충족: 대항요건과 확정일자를 그 상대방(후순위권리자 그 밖의 채권자)보다 앞서 갖췄다.
막는 사유는 보지 않는다.
법률 제4188호 부칙 제3항: 1989. 12. 30. 전에 담보물권을 취득한 자에게는 종전 규정(우선변제권 없음)에 의한다. -/
def PriRequisites (w : World) : Prop :=
  LeaseCovered w ∧
  ((w.rival = .unsecured ∧ Perfected w ∧ ∃ f : Nat, w.fixedDate = some f) ∨
   ((w.rival = .secured ∨ w.rival = .creditor) ∧
     ∃ r : Nat, w.rivalDate = some r ∧ PriorityBefore w r ∧ (w.rival = .secured → 19891230 ≤ r)))

/-- 임차인이 환가대금에서 그 상대방보다 우선하여 보증금을 변제받을 수 있다: 요건을 갖췄고 막는 사유가 없다. -/
def Priority (w : World) : Prop := PriRequisites w ∧ ¬ PriDefeated w

/-! ## 소액임차인: 법 제8조, 시행령 제11조 (구 제4조, 구 제3조 제1항)

기준표는 `docs/lease3/versions.md` §5의 것이다. 상한은 지역 구분(`Loc`)별로 적고, 소재지에서 지역 구분을 정하는 것은 `LocIs`다. 현행(대통령령 제33254호)만 조문과 직접 대조했고, 그 전 구간은
legalize-kr 이력이 없어 `versions.md`와 `data/statutes`의 sha256 목록에 기댄다. -/

/-- 우선변제를 받을 임차인의 범위를 정한 시행령 구간. -/
inductive Tier
  /-- 대통령령 제11441호(1984. 6. 14.) 제3조 제1항. -/
  | k1
  /-- 제12283호(1987. 12. 1.) 제3조 제1항. -/
  | k2
  /-- 제12930호(1990. 2. 19.) 제4조. -/
  | k3
  /-- 제14785호(1995. 10. 19.) 제4조. -/
  | k4
  /-- 제17360호(2001. 9. 15.) 제4조. -/
  | k5
  /-- 제20971호(2008. 8. 21.) 제4조. -/
  | k6
  /-- 제22284호(2010. 7. 26. 시행) 제4조. -/
  | k7
  /-- 제25035호(2014. 1. 1. 시행) 제11조. -/
  | k8
  /-- 제27078호(2016. 3. 31.) 제11조. -/
  | k9
  /-- 제29162호(2018. 9. 18.) 제11조. -/
  | k10
  /-- 제31673호(2021. 5. 11.) 제11조. -/
  | k11
  /-- 제33254호(2023. 2. 21.) 제11조. -/
  | k12
  deriving Repr, DecidableEq

/-- 담보물권 취득일 `d`에 맞는 구간. 각 개정령 부칙의 경과조치(시행 전에 담보물권을 취득한 자에게는 종전 규정)에
따라 그 담보물권자와의 관계에서는 담보물권 취득 당시의 시행령을 쓴다.
`none`인 구간: 1984. 6. 14. 전(시행령을 확인하지 못함), 1989. 12. 30. ~ 1990. 2. 18.(법률 제4188호로 제8조가
바뀌었으나 제12930호에 경과조치가 없어 어느 기준인지 확인하지 못함). -/
def tierOf (d : Nat) : Option Tier :=
  if d < 19840614 then none
  else if d < 19871201 then some .k1
  else if d < 19891230 then some .k2
  else if d < 19900219 then none
  else if d < 19951019 then some .k3
  else if d < 20010915 then some .k4
  else if d < 20080821 then some .k5
  else if d < 20100726 then some .k6
  else if d < 20140101 then some .k7
  else if d < 20160331 then some .k8
  else if d < 20180918 then some .k9
  else if d < 20210511 then some .k10
  else if d < 20230221 then some .k11
  else some .k12

/-- 구간과 지역 구분에 따른 보증금 상한(원, "이하"). `none`은 그 구간의 문언으로 정하지 못하는 지역이다
(1995. 10. 19. 전 "직할시" 문언과 광역시 군지역). -/
def limit : Tier → Loc → Option Nat
  -- 서울특별시 및 직할시 / 기타
  | .k1, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 3000000
    | .metroCounty => none
    | _ => some 2000000
  | .k2, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 5000000
    | .metroCounty => none
    | _ => some 4000000
  | .k3, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 20000000
    | .metroCounty => none
    | _ => some 15000000
  -- 특별시 및 광역시(군지역 제외) / 기타
  | .k4, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 30000000
    | _ => some 20000000
  -- 과밀억제권역 / 광역시(군지역과 인천광역시지역 제외) / 그 밖
  | .k5, l => match l with
    | .seoul | .incheonOvercrowded | .gyeonggiOvercrowded => some 40000000
    | .metro => some 35000000
    | _ => some 30000000
  | .k6, l => match l with
    | .seoul | .incheonOvercrowded | .gyeonggiOvercrowded => some 60000000
    | .metro => some 50000000
    | _ => some 40000000
  -- 서울 / 과밀억제권역(서울 제외) / 광역시(과밀억제권역·군지역 제외), 안산·용인·김포·광주시 / 그 밖
  | .k7, l => match l with
    | .seoul => some 75000000
    | .incheonOvercrowded | .gyeonggiOvercrowded => some 65000000
    | .metro | .incheonOther | .ansan | .yongin | .gimpo | .gwangjuSi => some 55000000
    | _ => some 40000000
  | .k8, l => match l with
    | .seoul => some 95000000
    | .incheonOvercrowded | .gyeonggiOvercrowded => some 80000000
    | .metro | .incheonOther | .ansan | .yongin | .gimpo | .gwangjuSi => some 60000000
    | _ => some 45000000
  -- 제3호에 세종특별자치시 추가
  | .k9, l => match l with
    | .seoul => some 100000000
    | .incheonOvercrowded | .gyeonggiOvercrowded => some 80000000
    | .metro | .incheonOther | .sejong | .ansan | .yongin | .gimpo | .gwangjuSi => some 60000000
    | _ => some 50000000
  -- 제2호: 과밀억제권역, 세종·용인·화성 / 제3호: 광역시, 안산·김포·광주·파주
  | .k10, l => match l with
    | .seoul => some 110000000
    | .incheonOvercrowded | .gyeonggiOvercrowded | .sejong | .yongin | .hwaseong => some 100000000
    | .metro | .incheonOther | .ansan | .gimpo | .gwangjuSi | .paju => some 60000000
    | _ => some 50000000
  -- 제2호: 과밀억제권역, 세종·용인·화성·김포 / 제3호: 광역시, 안산·광주·파주·이천·평택
  | .k11, l => match l with
    | .seoul => some 150000000
    | .incheonOvercrowded | .gyeonggiOvercrowded | .sejong | .yongin | .hwaseong | .gimpo => some 130000000
    | .metro | .incheonOther | .ansan | .gwangjuSi | .paju | .icheon | .pyeongtaek => some 70000000
    | _ => some 60000000
  | .k12, l => match l with
    | .seoul => some 165000000
    | .incheonOvercrowded | .gyeonggiOvercrowded | .sejong | .yongin | .hwaseong | .gimpo => some 145000000
    | .metro | .incheonOther | .ansan | .gwangjuSi | .paju | .icheon | .pyeongtaek => some 85000000
    | _ => some 75000000

/-- 담보물권 취득일 `r`과 지역 구분 `l`에 맞는 보증금 상한. -/
def limitAt (r : Nat) (l : Loc) : Option Nat :=
  match tierOf r with
  | some t => limit t l
  | none => none

/-- 소재지(`site`)와 과밀억제권역 해당 여부(`overcrowded`)가 정하는 시행령의 지역 구분.
서울특별시는 그 자체로 한 구분이다. 인천광역시(군지역 제외)와 경기도의 시·군은 과밀억제권역에 드는지에 따라 갈린다.
그 밖의 소재지는 과밀억제권역과 무관하게 정해진다(시행령이 이름을 들어 정한 시, 광역시, 군지역, 그 밖의 지역). -/
def LocIs (w : World) (l : Loc) : Prop :=
  ∃ s : Site, w.site = some s ∧
    match s with
    | .seoul => l = .seoul
    | .incheon => (w.overcrowded ∧ l = .incheonOvercrowded) ∨ (¬ w.overcrowded ∧ l = .incheonOther)
    | .gyeonggi => (w.overcrowded ∧ l = .gyeonggiOvercrowded) ∨ (¬ w.overcrowded ∧ l = .other)
    | .metro => l = .metro
    | .metroCounty => l = .metroCounty
    | .sejong => l = .sejong
    | .ansan => l = .ansan
    | .yongin => l = .yongin
    | .gimpo => l = .gimpo
    | .gwangjuSi => l = .gwangjuSi
    | .hwaseong => l = .hwaseong
    | .paju => l = .paju
    | .icheon => l = .icheon
    | .pyeongtaek => l = .pyeongtaek
    | .other => l = .other

/-- 법 제8조 제3항, 시행령 제11조(구 제4조, 구 제3조 제1항): 우선변제를 받을 임차인의 범위에 든다.
상대방이 담보물권자이면 그 담보물권 취득일의 시행령 구간과 지역 구분의 상한으로 정한다.
법률 제3682호 부칙 제4항: 1984. 1. 1. 전에 담보물권을 취득한 자에게는 제8조를 적용하지 않는다.
기준표가 정하지 못하는 구간·소재지와 상대방이 담보물권자가 아닌 경우(어느 구간을 쓸지 부칙에 없다)에는
법원의 판단(`smallInGap`)을 받는다. -/
def SmallTenant (w : World) : Prop :=
  (w.rival = .secured ∧
    ∃ (r : Nat) (dep : Nat), w.rivalDate = some r ∧ w.deposit = some dep ∧ 19840101 ≤ r ∧
      ((∃ (l : Loc) (lim : Nat), LocIs w l ∧ limitAt r l = some lim ∧ dep ≤ lim) ∨
       ((tierOf r = none ∨ ∃ l : Loc, LocIs w l ∧ limitAt r l = none) ∧ w.smallInGap))) ∨
  (w.rival ≠ .secured ∧ w.smallInGap)

/-- 법 제8조 제1항 후문: 주택에 대한 경매신청의 등기 전에 제3조 제1항의 요건을 갖췄다. -/
def AuctionTimely (w : World) : Prop :=
  ∃ a d : Nat, w.auctionReg = some a ∧ d < a ∧ RequisitesBy w d

/-- 제8조 제1항 후문의 요건을 채웠거나, 1989. 12. 30. 전 담보물권자와의 관계에서 그 요건 없이도 종전 규정상
우선변제권이 있다고 법원이 판단했다(`oldLawUntimed`의 설명을 본다). -/
def SmallTiming (w : World) : Prop :=
  AuctionTimely w ∨
  (w.rival = .secured ∧ (∃ r : Nat, w.rivalDate = some r ∧ r < 19891230) ∧ w.oldLawUntimed)

/-- [법리] 주된 목적이 주택의 사용·수익이 아니라 소액임차인으로 보호받아 부당한 이득을 얻는 데 있는 임대차의
임차인은 소액임차인으로 보호하지 않는다(2001다14733, 2007다23203, 2013다62223). -/
def Abuse (w : World) : Prop := w.leased = true ∧ w.abusive

/-- 소액임차인의 우선변제권을 막는 사유가 있다. -/
def SmallDefeated (w : World) : Prop :=
  Sham w ∨ NoTitle w ∨ Abuse w ∨ (∃ a : Nat, w.auctionReg = some a ∧ NoNoticeBefore w a) ∨ PriLost w ∨ TermBar w

/-- 제8조 제1항의 요건 충족: 소액임차인이고 시기 요건을 갖췄다. 상대방은 조문상 "다른 담보물권자"다. 막는 사유는 보지 않는다. 상대방이 담보물권자가 아닌 경우는 `SmallTenant`가 법원의 판단에 맡긴다. -/
def SmallRequisites (w : World) : Prop :=
  LeaseCovered w ∧ SmallTenant w ∧ SmallTiming w

/-- 임차인이 보증금 중 일정액을 그 상대방보다 우선하여 변제받을 수 있다: 요건을 갖췄고 막는 사유가 없다. -/
def SmallPriority (w : World) : Prop := SmallRequisites w ∧ ¬ SmallDefeated w

/-! ## 규칙에 관한 일반 정리 -/

/-- 주민등록을 `r`일 이후에 마쳤으면 `r` 전에 효력이 생기지 않는다. -/
theorem not_effective_of_registered_late (w : World) (r y : Nat) (hy : w.registered = some y) (h : r ≤ y) :
    ¬ EffectiveBefore w r := by
  intro ⟨d, hd, x, y', _, hy', _, hyd⟩
  rw [hy] at hy'
  cases hy'
  omega

/-- 주택을 `r`일 이후에 인도받았으면 `r` 전에 효력이 생기지 않는다. -/
theorem not_effective_of_delivered_late (w : World) (r x : Nat) (hx : w.delivered = some x) (h : r ≤ x) :
    ¬ EffectiveBefore w r := by
  intro ⟨d, hd, x', y, hx', _, hxd, _⟩
  rw [hx] at hx'
  cases hx'
  omega

/-- 주민등록을 마치지 않았으면 대항요건이 없다. -/
theorem not_perfected_of_no_registration (w : World) (h : w.registered = none) : ¬ Perfected w := by
  intro ⟨d, x, y, _, hy, _, _⟩
  rw [h] at hy
  cases hy

/-- 주택을 인도받지 않았으면 대항요건이 없다. -/
theorem not_perfected_of_no_delivery (w : World) (h : w.delivered = none) : ¬ Perfected w := by
  intro ⟨d, x, y, hx, _, _, _⟩
  rw [h] at hx
  cases hx

/-- `r` 전에 효력이 생겼으면 대항요건을 갖춘 것이다. -/
theorem perfected_of_effective (w : World) (r : Nat) (h : EffectiveBefore w r) : Perfected w :=
  let ⟨d, _, hd⟩ := h
  ⟨d, hd⟩

/-- 인도일 `x`, 주민등록일 `y`가 모두 `r` 전이면 `r` 전에 효력이 생긴다. -/
theorem effective_intro (w : World) (r x y : Nat) (hx : w.delivered = some x) (hy : w.registered = some y)
    (hxr : x < r) (hyr : y < r) : EffectiveBefore w r :=
  ⟨max x y, by omega, x, y, hx, hy, by omega, by omega⟩

/-- 기준일 전에 효력이 생기지 않았으면 대항할 수 없다. -/
theorem not_opposable_of_not_effective (w : World) (r : Nat) (hr : refDate w = some r)
    (h : ¬ EffectiveBefore w r) : ¬ Opposable w := by
  intro ⟨⟨_, r', hr', he⟩, _⟩
  rw [hr] at hr'
  cases hr'
  exact h he.1

/-- 이 법이 적용되는 임대차가 아니면 대항할 수 없다. -/
theorem not_opposable_of_not_covered (w : World) (h : ¬ LeaseCovered w) : ¬ Opposable w :=
  fun o => h o.1.1

/-- 확정일자가 없으면 우선변제권이 없다. -/
theorem not_priority_of_no_fixed_date (w : World) (h : w.fixedDate = none) : ¬ Priority w := by
  intro ⟨⟨_, hp⟩, _⟩
  rcases hp with ⟨_, _, f, hf⟩ | ⟨_, r, _, ⟨_, f, hf, _⟩, _⟩ <;> (rw [h] at hf; cases hf)

/-- 상대방(담보물권자·그 밖의 권리자)의 권리 취득일 전에 효력이 생기지 않았으면 그보다 우선하지 못한다. -/
theorem not_priority_of_not_effective (w : World) (r : Nat) (hk : w.rival = .secured ∨ w.rival = .creditor)
    (hr : w.rivalDate = some r) (h : ¬ EffectiveBefore w r) : ¬ Priority w := by
  intro ⟨⟨_, hp⟩, _⟩
  rcases hp with ⟨hu, _⟩ | ⟨_, r', hr', ⟨he, _⟩, _⟩
  · rcases hk with hk | hk <;> (rw [hk] at hu; cases hu)
  · rw [hr] at hr'
    cases hr'
    exact h he

/-- 확정일자가 상대방의 권리 취득일 이후면 그보다 우선하지 못한다. -/
theorem not_priority_of_fixed_late (w : World) (r f : Nat) (hk : w.rival = .secured ∨ w.rival = .creditor)
    (hr : w.rivalDate = some r) (hf : w.fixedDate = some f) (h : r ≤ f) : ¬ Priority w := by
  intro ⟨⟨_, hp⟩, _⟩
  rcases hp with ⟨hu, _⟩ | ⟨_, r', hr', ⟨_, f', hf', hlt⟩, _⟩
  · rcases hk with hk | hk <;> (rw [hk] at hu; cases hu)
  · rw [hr] at hr'
    cases hr'
    rw [hf] at hf'
    cases hf'
    omega

/-- 지역 구분은 하나로 정해진다. -/
theorem locIs_unique (w : World) (l l' : Loc) (h : LocIs w l) (h' : LocIs w l') : l = l' := by
  obtain ⟨s, hs, hm⟩ := h
  obtain ⟨s', hs', hm'⟩ := h'
  rw [hs] at hs'
  cases hs'
  cases s <;> simp only at hm hm'
  all_goals first
    | (rw [hm, hm'])
    | (rcases hm with ⟨ho, rfl⟩ | ⟨ho, rfl⟩ <;> rcases hm' with ⟨ho', rfl⟩ | ⟨ho', rfl⟩ <;>
        first | rfl | exact absurd ho ho' | exact absurd ho' ho)

/-- 과밀억제권역과 무관하게 정해지는 소재지의 지역 구분(서울, 인천 아닌 광역시, 군지역, 이름을 들어 정한 시, 그 밖).
`h`는 `rfl`로 닫는다. 예: `locIs_plain w .seoul .seoul hf.f3 rfl`. -/
theorem locIs_plain (w : World) (s : Site) (l : Loc) (hs : w.site = some s)
    (h : (match s with
      | .seoul => l = .seoul
      | .incheon => False
      | .gyeonggi => False
      | .metro => l = .metro
      | .metroCounty => l = .metroCounty
      | .sejong => l = .sejong
      | .ansan => l = .ansan
      | .yongin => l = .yongin
      | .gimpo => l = .gimpo
      | .gwangjuSi => l = .gwangjuSi
      | .hwaseong => l = .hwaseong
      | .paju => l = .paju
      | .icheon => l = .icheon
      | .pyeongtaek => l = .pyeongtaek
      | .other => l = .other)) : LocIs w l := by
  refine ⟨s, hs, ?_⟩
  cases s <;> simp only at h ⊢ <;> first | exact h | exact h.elim

/-- 인천광역시(군지역 제외)의 지역 구분은 과밀억제권역에 드는지에 따라 둘 중 하나다. -/
theorem locIs_incheon (w : World) (hs : w.site = some .incheon) :
    (w.overcrowded ∧ LocIs w .incheonOvercrowded) ∨ (¬ w.overcrowded ∧ LocIs w .incheonOther) := by
  by_cases ho : w.overcrowded
  · exact Or.inl ⟨ho, .incheon, hs, Or.inl ⟨ho, rfl⟩⟩
  · exact Or.inr ⟨ho, .incheon, hs, Or.inr ⟨ho, rfl⟩⟩

/-- 경기도 시·군의 지역 구분은 과밀억제권역에 드는지에 따라 둘 중 하나다. -/
theorem locIs_gyeonggi (w : World) (hs : w.site = some .gyeonggi) :
    (w.overcrowded ∧ LocIs w .gyeonggiOvercrowded) ∨ (¬ w.overcrowded ∧ LocIs w .other) := by
  by_cases ho : w.overcrowded
  · exact Or.inl ⟨ho, .gyeonggi, hs, Or.inl ⟨ho, rfl⟩⟩
  · exact Or.inr ⟨ho, .gyeonggi, hs, Or.inr ⟨ho, rfl⟩⟩

/-- 담보물권자에 대한 관계에서, 기준표로 보증금 상한이 정해지면 그 이하인 임차인은 소액임차인이다. -/
theorem smallTenant_intro (w : World) (r : Nat) (l : Loc) (dep lim : Nat) (hk : w.rival = .secured)
    (hr : w.rivalDate = some r) (hl : LocIs w l) (hd : w.deposit = some dep) (h84 : 19840101 ≤ r)
    (hlim : limitAt r l = some lim) (h : dep ≤ lim) : SmallTenant w :=
  Or.inl ⟨hk, r, dep, hr, hd, h84, Or.inl ⟨l, lim, hl, hlim, h⟩⟩

/-- 담보물권자에 대한 관계에서, 기준표로 정해진 보증금 상한을 넘으면 소액임차인이 아니다. -/
theorem not_smallTenant_of_over (w : World) (r : Nat) (l : Loc) (dep lim : Nat) (hk : w.rival = .secured)
    (hr : w.rivalDate = some r) (hl : LocIs w l) (hd : w.deposit = some dep) (hlim : limitAt r l = some lim)
    (h : lim < dep) : ¬ SmallTenant w := by
  intro hs
  rcases hs with ⟨_, r', dep', hr', hd', _, hm⟩ | ⟨hne, _⟩
  · rw [hr] at hr'
    rw [hd] at hd'
    cases hr'
    cases hd'
    rcases hm with ⟨l', lim', hl', hlim', hle⟩ | ⟨hgap, _⟩
    · have hll := locIs_unique w l l' hl hl'
      subst hll
      rw [hlim] at hlim'
      cases hlim'
      omega
    · rcases hgap with ht | ⟨l', hl', hnone⟩
      · simp [limitAt, ht] at hlim
      · have hll := locIs_unique w l l' hl hl'
        subst hll
        rw [hlim] at hnone
        cases hnone
  · exact hne hk

/-- 1984. 1. 1. 전에 담보물권을 취득한 자에게는 소액임차인의 우선변제권을 주장하지 못한다. -/
theorem not_smallTenant_of_pre1984 (w : World) (r : Nat) (hk : w.rival = .secured) (hr : w.rivalDate = some r)
    (h : r < 19840101) : ¬ SmallTenant w := by
  intro hs
  rcases hs with ⟨_, r', _, hr', _, h84, _⟩ | ⟨hne, _⟩
  · rw [hr] at hr'
    cases hr'
    omega
  · exact hne hk

/-- 소액임차인의 범위에 들지 않으면 제8조의 우선변제권이 없다. -/
theorem not_smallPriority_of_not_small (w : World) (h : ¬ SmallTenant w) : ¬ SmallPriority w :=
  fun s => h s.1.2.1

/-- 1989. 12. 30. 이후에 담보물권을 취득한 자에 대한 관계에서, 경매신청의 등기 전에 대항요건을 갖추지 못했으면
제8조의 우선변제권이 없다. -/
theorem not_smallPriority_of_not_timely (w : World) (r : Nat) (hr : w.rivalDate = some r) (h89 : 19891230 ≤ r)
    (h : ¬ AuctionTimely w) : ¬ SmallPriority w := by
  intro ⟨⟨_, _, ht⟩, _⟩
  rcases ht with ht | ⟨_, ⟨r', hr', hlt⟩, _⟩
  · exact h ht
  · rw [hr] at hr'
    cases hr'
    omega

/-- 상대방이 담보물권자가 아니면 후문의 요건(경매신청 등기 전 대항요건)은 시기를 가리지 않고 필요하다. -/
theorem not_smallPriority_of_not_timely_nonsecured (w : World) (hk : w.rival ≠ .secured)
    (h : ¬ AuctionTimely w) : ¬ SmallPriority w := by
  intro ⟨⟨_, _, ht⟩, _⟩
  rcases ht with ht | ⟨hs, _, _⟩
  · exact h ht
  · exact hk hs

/-- 대항력을 막는 사유가 있으면 주장할 수 없다. -/
theorem not_opposable_of_defeated (w : World) (h : OppDefeated w) : ¬ Opposable w :=
  fun o => o.2 h

theorem not_priority_of_defeated (w : World) (h : PriDefeated w) : ¬ Priority w :=
  fun o => o.2 h

theorem not_smallPriority_of_defeated (w : World) (h : SmallDefeated w) : ¬ SmallPriority w :=
  fun o => o.2 h

end VJK.Civil.Lease
