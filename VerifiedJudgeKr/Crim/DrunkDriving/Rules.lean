import VerifiedJudgeKr.Basic

/-!
# 도로교통법 제44조·제148조의2 (구 제41조·제109조·제107조의2·제150조): 음주운전·음주측정거부 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/도로교통법/`의 `index.tsv`와
`docs/dui44/rules.json`, 개정 이력은 `docs/dui44/versions.md`에 있다. 각 정의 옆에 조문 번호와 개정 공포번호·시행일을 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 행위일, 법원이 인정한 혈중알코올농도,
   차의 종류, 조작의 정도, 장소, 측정 요구의 방법과 그에 대한 반응, 위반 전력 횟수 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/dui44/rules.json`의 `evaluative` 목록):
   "술에 취한 상태에 있다고 인정할 만한 상당한 이유"처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/dui44/rules.json`의 `doctrines`에 적는다.

형사재판에서 구성요건 사실은 합리적 의심 없이 증명되어야 인정된다. 그래서 `World`는 "법원이 인정한 사실"의 세계이고,
`bac`는 법원이 운전 당시의 농도를 무엇으로 판단했는지(다툼 없는 값, 운전 뒤의 측정치, 위드마크 계산값 등)다.
판례가 말한 증명력 법리(상승기, 역추산의 오차, 가장 유리한 수치, 입 헹구기)만 규칙(`Proves`)으로 옮겼다. 그 밖의 증명력 판단
("여러 사정을 종합")은 `bacEnough`로 받는다. 증거능력 판단을 푸는 규칙은 없다. "기준치 이상이었다고 단정할 수 없다"는
판단 자체(`¬ OverLimit w`)만 있는 쟁점은 그것이 곧 다툰 점이라 증명으로 두지 않는다.

판례 파일(`Crim/DrunkDriving/Cases/`)은 `Findings w`와 `Assessments w`에서 `rules.json`의 `goals` 가운데 하나를 증명한다.
사람 검토 전이다.
-/

namespace VJK.Crim.DrunkDriving

/-! ## 원자 사실의 어휘 -/

/-- 판결문이 이 사건에 적용한 벌칙 조문(사실). 조문 위치는 `docs/dui44/versions.md` §1. -/
inductive Penalty
  /-- 구 도로교통법 제109조 제2호·제3호(1985. 2. 5.~1990. 11. 1.). -/
  | art109
  /-- 구 도로교통법 제107조의2(1990. 11. 2.~2006. 5. 31.). -/
  | art107_2
  /-- 도로교통법 제150조 제1호·제2호(2006. 6. 1.~2009. 10. 1.). -/
  | art150
  /-- 도로교통법 제148조의2(2009. 10. 2.~). -/
  | art148_2
  deriving Repr, DecidableEq

/-- 차의 종류(사실). "자동차등"은 자동차와 원동기장치자전거다(도로교통법 제2조). -/
inductive Vehicle
  /-- 자동차(승용·승합·화물·특수·이륜자동차). -/
  | automobile
  /-- 원동기장치자전거. -/
  | moped
  /-- 노면전차. -/
  | tram
  /-- 자전거. -/
  | bicycle
  /-- 그 밖(개인형 이동장치, 건설기계 등). 이 규칙은 다루지 않는다. -/
  | other
  deriving Repr, DecidableEq

/-- 피고인이 차에 한 조작의 정도(사실). -/
inductive Operation
  /-- 차를 몰아 움직였다(주행했다). -/
  | drove
  /-- 시동을 걸고 기어를 조작하고 제동장치를 해제하는 등 발진을 위한 조작을 했다(차가 움직였는지는 적혀 있지 않다). -/
  | launched
  /-- 시동만 걸었다. -/
  | engineOnly
  /-- 조작하지 않았다. -/
  | noOp
  /-- 직접 조작하지 않고 자율주행시스템을 사용했다. -/
  | autonomousUse
  deriving Repr, DecidableEq

/-- 차를 조작한 곳(사실). 아파트 단지·구내 등이 도로인지는 평가(`openToPublic`)가 정한다. -/
inductive Place
  /-- 판결문이 도로(차도, 교차로, 고속도로 등)라고 적은 곳. -/
  | road
  /-- 주차장·구내 등에서 나와 차의 일부라도 도로에 들어섰다. -/
  | partlyOnRoad
  /-- 차 전부가 노상주차장 안에 있었다. -/
  | streetParking
  /-- 아파트 단지, 대학 구내, 건물 주차장 등 구역 안에서만 움직였다. -/
  | premises
  deriving Repr, DecidableEq

/-- 경찰공무원이 요구한 측정 방법(사실). -/
inductive Request
  /-- 호흡측정기(음주측정기)에 의한 측정. -/
  | breathalyzer
  /-- 음주감지기에 의한 시험. -/
  | sensor
  /-- 혈액 채취. -/
  | blood
  deriving Repr, DecidableEq

/-- 측정 요구에 대한 반응(사실). -/
inductive Response
  /-- 측정을 거부했다(응하지 않았다). -/
  | refused
  /-- 불대를 물었으나 측정에 필요한 만큼 숨을 불어넣지 않아 수치가 나오지 않았다(부는 시늉 포함). -/
  | insufficient
  /-- 측정에 응했다. -/
  | complied
  deriving Repr, DecidableEq

/-- 법원이 운전 당시의 혈중알코올농도를 판단한 바탕(사실). 수치의 단위는 1/1000%(0.052% → 52)다.
법원이 바탕으로 삼지 않은 어긋나는 자료가 판결문에 있으면 빼지 않고 `withOther`로 적는다. -/
inductive Bac
  /-- 상고심에서 다투지 않은, 법원이 인정한 운전 당시의 농도. 다툰 인정은 여기에 적지 않고 아래의 바탕으로 적는다. -/
  | found (b : Nat)
  /-- 운전을 마친 뒤에 잰 수치 또는 그 수치에서 되돌려 셈한 값. 걸린 시간은 `sinceDrive`·`sinceDrink`에 적는다. -/
  | later (r : Nat)
  /-- 운전을 마치고 `sinceDrive`분 뒤에 잰 수치 r에, 피고인에게 가장 유리한 시간당 0.008%의 감소치를 더하는 역추산. -/
  | retro (r : Nat)
  /-- 위드마크 공식으로 계산한 운전 당시의 농도(운전 뒤에 더 마신 술의 몫을 뺀 값 포함).
  `favorable`은 피고인에게 가장 유리한 수치를 넣었는지다. -/
  | widmark (r : Nat) (favorable : Bool)
  /-- 물로 입 안을 헹구지 않은 상태에서 한 호흡측정의 수치. -/
  | unrinsed (r : Nat)
  /-- 단속 현장에서 잰 호흡측정의 수치. 운전자가 뒤에 채혈을 요구했으나 경찰이 실시하지 않았다(`bloodAsk`). -/
  | objected (r : Nat)
  /-- `e`를 바탕으로 판단했으나, 운전 당시의 농도를 `b`로 볼 만한 다른 자료(혈액 측정치와 함께 있는 호흡측정치, 수사보고서 등)도 있다. -/
  | withOther (e : Bac) (b : Nat)
  deriving Repr, DecidableEq

/-- 공소가 제기된 재범 가중처벌 조항(2019. 6. 25. 시행 제148조의2 제1항)의 부분(사실). -/
inductive RepeatPart
  /-- 제44조 제1항 위반 전력이 있는 사람이 다시 제1항을 위반한 부분. -/
  | drunkAfterDrunk
  /-- 제44조 제2항 위반 전력이 있는 사람이 다시 제1항을 위반한 부분. -/
  | drunkAfterRefusal
  /-- 다시 제44조 제2항을 위반한 부분. -/
  | refusalAgain
  deriving Repr, DecidableEq

/-- [평가] 행위일을 알 수 없고 구법 표기로도 가려지지 않을 때, 행위가 그 날짜 이후다. -/
opaque unknownSince : Date → Prop

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 행위일(운전일. 측정거부는 측정 요구일). 판결문에 없으면 `none`. 선고일로 대신하지 않는다. -/
  actDate : Option Date
  /-- 판결문이 이 사건 행위에 적용한 법을 "구 도로교통법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n.
  표기가 없으면 `none`. 전과에 적용된 법의 표기는 옮기지 않는다. -/
  lawBefore : Option Nat
  /-- 판결문이 이 사건에 적용한 벌칙 조문. 참조조문의 "(현행 제n조 참조)" 괄호 안 조문은 옮기지 않는다. -/
  penalty : Option Penalty
  -- 운전
  vehicle : Option Vehicle
  operation : Option Operation
  /-- 차가 고장·결함 등으로 애초부터 객관적으로 발진할 수 없는 상태였다. -/
  unableToLaunch : Bool
  place : Option Place
  -- 술에 취한 상태
  /-- 법원이 운전 당시의 농도를 판단한 바탕. 다투지 않은 하한만 있으면 `∃ b, w.bac = some (.found b) ∧ 50 ≤ b` 꼴로 옮긴다. -/
  bac : Option Bac
  /-- 마지막으로 술을 마신 때부터 운전을 마친 때까지의 시간(분). -/
  sinceDrink : Option Nat
  /-- 운전을 마친 때부터 농도를 잰 때까지의 시간(분). -/
  sinceDrive : Option Nat
  /-- 호흡측정 결과를 알려 확인을 구한 때부터 운전자가 채혈을 요구한 때까지의 시간(분). -/
  bloodAsk : Option Nat
  -- 측정 요구와 반응
  request : Option Request
  response : Option Response
  /-- 거듭된 요구에도 숨을 부는 시늉 같은 소극적 거부가 일정 시간 계속 반복되었다. -/
  repeated : Bool
  /-- 호흡측정기가 작동하는 데 필요한 호흡유량(ml). -/
  flowNeeded : Option Nat
  /-- 피고인의 폐활량(ml). -/
  flowMax : Option Nat
  /-- 음주운전 일제단속에서 적발되었다(운전 행태에 이상이 있어 멈춰 세운 것이 아니다). -/
  checkpoint : Bool
  /-- 음주감지기에 의한 시험에서 음주반응이 나왔다. -/
  sensorPositive : Bool
  /-- 측정 요구 당시 피고인에게 술 냄새, 붉은 혈색, 비틀거림 같은 술에 취한 징후가 없었다(법원이 인정한 외관). -/
  looksSober : Bool
  /-- 측정 요구를 받을 때 피고인이 경찰관서 등으로 연행·체포·보호조치되어 있었다. -/
  inCustody : Bool
  -- 장소의 이용 상황
  /-- 특정인들 또는 그들과 관련된 특정한 용건이 있는 사람들만 쓸 수 있는 곳이다. -/
  usersLimited : Bool
  /-- 그 이용자나 운영자가 자주적으로 관리하는 곳이다. -/
  selfManaged : Bool
  -- 위반 전력
  /-- 이 사건 행위 전에 제44조 제1항(구 제41조 제1항)을 위반해 음주운전한 횟수(법원이 인정한 것).
  개정 전의 위반, 형이 실효된 전과, 확정판결이 없는 위반도 센다(`RepeatSubject`의 [법리]). -/
  priorDrunk : Option Nat
  /-- 이 사건 행위 전에 제44조 제2항(구 제41조 제2항)을 위반해 측정을 거부한 횟수. -/
  priorRefusal : Option Nat
  /-- 공소가 제기된 재범 가중처벌 조항의 부분. -/
  repeatPart : Option RepeatPart
  -- 평가적 원시 술어
  /-- [평가][법리 bac_overall] 운전과 측정 사이의 시간, 수치와 기준치의 차이, 음주 시간과 양, 행동 양상, 사고 경위 등
  여러 사정을 종합하면 운전 당시의 농도가 적어도 이 값(1/1000%) 이상이었다고 볼 수 있다(2013도6285). -/
  bacEnough : Nat → Prop
  /-- [평가] 측정치나 계산값을 운전 당시의 농도로 볼 수 없는 특별한 사정이 있다. -/
  bacDoubt : Prop
  /-- [평가] 바탕으로 삼지 않은 다른 자료(`Bac.withOther`)를 믿어 운전 당시의 농도를 인정할 수 있다. -/
  otherOk : Prop
  /-- [평가] 행위일도 구법 표기도 없는 사건에서, 법원이 적용한 구 제41조 제2항의 측정 사유가 교통안전과 위험방지의
  필요뿐이다(법률 제4872호 시행 전의 문언). -/
  safetyOnlyLaw : Prop
  /-- [평가] 술에 취한 상태에 있다고(술에 취한 상태에서 운전하였다고) 인정할 만한 상당한 이유가 있다.
  [법리 suspicion] 측정 요구 당시의 외관·태도·운전 행태 등 객관적 사정을 종합해 판단한다(2001도5987, 2000도6026). -/
  suspicion : Prop
  /-- [평가] 측정 요구 당시 교통의 안전과 위험방지를 위해 측정이 필요하다(제44조 제2항, 구 제41조 제2항). -/
  safetyNeed : Prop
  /-- [평가] 측정 요구 당시의 연행·체포·보호조치가 적법하다(임의동행, 현행범체포, 보호조치의 요건). -/
  custodyLawful : Prop
  /-- [평가][법리 refusal_clear] 측정에 응할 의사가 없음이 객관적으로 명백하다(2013도8481, 2017도5115). -/
  refusalClear : Prop
  /-- [평가][법리 unable_to_blow] 신체 이상 등으로 호흡측정기에 의한 측정이 불가능하거나 심히 곤란하다(2002도4220, 2005도7125, 2010도2935). -/
  unableToBlow : Prop
  /-- [평가] 구역(`Place.premises`)이 현실적으로 불특정 다수의 사람 또는 차마가 통행할 수 있도록 공개된 장소로서
  도로교통법 제2조 제1호의 도로다. -/
  openToPublic : Prop
  /-- 판결문이 음주운전 금지·측정 조문으로 "도로교통법 제41조"를 든다. 2006. 5. 31.까지의 번호(지금의 제44조)라
  구법 사건임이 드러난다. -/
  citesArt41 : Bool
  -- 판결문에 행위일도 구법 표기도 없고 적용 벌칙이 제148조의2인 사건의, 알 수 없는 행위일(`Unmarked`).
  -- 사실로 적는 필드가 아니다.
  unmarkedDate : Date
  /-- [평가] 행위일이 판결문에 없고 구법 표기·벌칙 조문으로도 가려지지 않을 때, 행위가 그 날짜 이후다. -/
  undatedSince : Date → Prop := unknownSince

/-! ## 조문 버전

행위시법을 적용한다(법률 제9580호 부칙 제2항, 제10790호 부칙 제5조 등). 행위일이 판결문에 있으면 행위일로,
없으면 "제n호로 개정되기 전의 것" 표기로, 그것도 없으면 적용 벌칙 조문으로 버전을 고른다. 선고일은 쓰지 않는다. -/

/-- 버전 조건: 행위일 → 구법 표기 → 그 밖의 순서로 본다. -/
def byVersion (w : World) (onDate : Date → Prop) (onLaw : Nat → Prop) (onNone : Prop) : Prop :=
  match w.actDate with
  | some d => onDate d
  | none =>
    match w.lawBefore with
    | some n => onLaw n
    | none => onNone

/-- 행위일·구법 표기가 없고 벌칙이 제148조의2인 사건. 그 조가 음주운전·측정불응의 벌칙이 된 것은 법률 제9580호
(2009. 10. 2. 시행)부터이고 그 뒤 처벌기준과 구간이 바뀌었으므로, 2009. 10. 2. 이후의 알 수 없는 날에 `p`가
성립하는지로 본다. 시기에 따라 갈리는 처벌기준·반복 가중은 참도 거짓도 증명되지 않는다.
장소 요건(`OffRoadIncluded`)에서는 판결문이 구 제41조를 들면 쓰지 않는다. -/
def Unmarked (w : World) (p : Date → Prop) : Prop :=
  w.penalty = some .art148_2 ∧ p (max 20091002 w.unmarkedDate)

/-- 적용 벌칙이 2009. 10. 1.까지의 조문(구 제109조, 구 제107조의2, 제150조)이다. -/
def OldPenalty (w : World) : Prop :=
  w.penalty = some .art109 ∨ w.penalty = some .art107_2 ∨ w.penalty = some .art150

/-- `date`에 시행된 개정(직전 법률 번호 `act`)이 행위에 적용된다. 구법 표기가 `sureAfter`보다 뒤이면 확실하고,
`act`와 `sureAfter` 사이이면 평가(`undatedSince`)에 맡긴다. 2009. 10. 1.까지의 벌칙이 적용됐으면 개정 전이다. -/
def SinceAmended (w : World) (date : Date) (act sureAfter : Nat) : Prop :=
  byVersion w (fun d => date ≤ d) (fun n => sureAfter < n ∨ (act < n ∧ w.undatedSince date))
    (Unmarked w (fun d => date ≤ d) ∨ (w.penalty ≠ some .art148_2 ∧ ¬ OldPenalty w ∧ w.undatedSince date))

/-- 술에 취한 상태의 기준이 혈중알코올농도 0.05% 이상이다.
구 시행령 제31조(대통령령 제11618호, 1985. 2. 5. 시행: 혈액 1mL당 0.5mg 이상. 제12826호, 1989. 10. 20.: 0.05% 이상),
법률 제7545호 제44조 제4항(2006. 6. 1.)부터 법률 제16037호 시행 전(2019. 6. 24.)까지.
1985. 2. 4. 이전(구 제39조, 구 시행령 제29조·제30조)은 이 규칙이 다루지 않는다. -/
def Std05 (w : World) : Prop :=
  byVersion w (fun d => 19850205 ≤ d ∧ d < 20190625) (fun n => 3744 < n ∧ n ≤ 16037) (OldPenalty w ∨ Unmarked w (fun d => d < 20190625))

/-- 기준이 0.03% 이상이다. 제44조 제4항(법률 제16037호, 부칙 제1조: 2019. 6. 25. 시행). -/
def Std03 (w : World) : Prop :=
  byVersion w (fun d => 20190625 ≤ d) (fun n => 16037 < n) (Unmarked w (fun d => 20190625 ≤ d))

/-- '운전'이 도로에서의 것만 뜻한다. 제2조 제24호(구 제2조 제19호) — 법률 제10382호 시행 전(2011. 1. 23.까지). -/
def RoadOnly (w : World) : Prop :=
  byVersion w (fun d => d < 20110124) (fun n => n ≤ 10382) (OldPenalty w)

/-- 제44조·제148조의2의 '운전'에 도로 외의 곳이 포함된다. 제2조 제24호(현행 제26호) 괄호
(법률 제10382호 부칙 제1조 단서: 2011. 1. 24. 시행). 구법 표기로는 제10790호보다 뒤의 개정 전 법이어야 확실하다. -/
def OffRoadIncluded (w : World) : Prop :=
  byVersion w (fun d => 20110124 ≤ d) (fun n => 10790 < n)
    (w.citesArt41 = false ∧ Unmarked w (fun d => 20110124 ≤ d))

/-- 측정거부죄의 주체가 "술에 취한 상태에 있는 자"다. 구 제109조 제3호(법률 제3744호, 1985. 2. 5.~1990. 11. 1.). -/
def Art109Era (w : World) : Prop :=
  byVersion w (fun d => 19850205 ≤ d ∧ d < 19901102) (fun n => 3744 < n ∧ n ≤ 4243) (w.penalty = some .art109)

/-- 측정거부죄의 주체가 "술에 취한 상태에 있다고 인정할(의심할) 만한 상당한 이유가 있는 사람"이다.
구 제107조의2 제2호(법률 제4243호, 1990. 11. 2. 시행. 제4518호로 1993. 7. 1.부터 "인정할 만한"),
제150조 제2호, 제148조의2. -/
def SuspicionEra (w : World) : Prop :=
  byVersion w (fun d => 19901102 ≤ d) (fun n => 4243 < n)
    (w.penalty = some .art107_2 ∨ w.penalty = some .art150 ∨ w.penalty = some .art148_2)

/-- 측정 사유가 교통안전과 위험방지의 필요뿐이다. 구 제41조 제2항 — 법률 제4872호 시행 전(1995. 6. 30.까지). -/
def SafetyOnly (w : World) : Prop :=
  byVersion w (fun d => d < 19950701) (fun n => n ≤ 4872) False

/-- 측정 사유에 "술에 취한 상태에서 운전하였다고 인정할 만한 상당한 이유"가 있다.
구 제41조 제2항(법률 제4872호, 1995. 7. 1. 시행), 제44조 제2항. 구 제107조의2는 그 전후에 걸쳐 있으므로 행위일도 구법 표기도
없으면 법원이 어느 문언을 적용했는지(`safetyOnlyLaw`)에 맡긴다. -/
def SuspicionGround (w : World) : Prop :=
  byVersion w (fun d => 19950701 ≤ d) (fun n => 4872 < n)
    (w.penalty = some .art150 ∨ w.penalty = some .art148_2 ∨ (w.penalty ≠ some .art109 ∧ ¬ w.safetyOnlyLaw))

/-- 제148조의2에 농도별 구간과 3회째 가중이 있다(법률 제10790호, 2011. 12. 9. 시행 ~ 제16037호 시행 전). -/
def Era2011 (w : World) : Prop :=
  byVersion w (fun d => 20111209 ≤ d ∧ d < 20190625) (fun n => 10790 < n ∧ n ≤ 16037) (Unmarked w (fun d => 20111209 ≤ d ∧ d < 20190625))

/-- 법률 제10790호 시행(2011. 12. 9.) 이후다. -/
def Since2011 (w : World) : Prop :=
  byVersion w (fun d => 20111209 ≤ d) (fun n => 10790 < n) (Unmarked w (fun d => 20111209 ≤ d))

/-- 제148조의2 제1항이 "제44조 제1항 또는 제2항을 2회 이상 위반한 사람"이다
(법률 제16037호, 2019. 6. 25. 시행 ~ 제17371호 시행 전 2020. 12. 9.). -/
def Era16037 (w : World) : Prop :=
  byVersion w (fun d => 20190625 ≤ d ∧ d < 20201210) (fun n => 16037 < n ∧ n ≤ 17371) (Unmarked w (fun d => 20190625 ≤ d ∧ d < 20201210))

/-- 위와 같은 문언에 개인형 이동장치 제외 괄호가 붙은 판(법률 제17371호, 2020. 12. 10. 시행 ~ 제19158호 시행 전 2023. 4. 3.). -/
def Era17371 (w : World) : Prop :=
  byVersion w (fun d => 20201210 ≤ d ∧ d < 20230404) (fun n => 17371 < n ∧ n ≤ 19158) (Unmarked w (fun d => 20201210 ≤ d ∧ d < 20230404))

/-- 법률 제19158호 제148조의2 제1항 시행(2023. 4. 4., 부칙 제1조 단서) 이후다. -/
def Since19158 (w : World) : Prop :=
  byVersion w (fun d => 20230404 ≤ d) (fun n => 19158 < n) False

/-- 제19158호 이후 재범 요건: 제44조 제1항 또는 제2항을 위반하여 벌금 이상의 형을 선고받고 그 형이 확정된 날부터
10년 내의 재위반(부칙 제2조: 시행 전에 확정된 전과에도 적용). 이를 적을 사실 칸이 없어 `opaque`로 두어
긍정도 부정도 증명되지 않게 한다. -/
opaque TenYearPrior (w : World) : Prop

/-! ## 운전: 제2조 제26호(구 제2조 제19호·제24호), 제44조 제1항(구 제41조 제1항) -/

/-- 제44조 제1항의 대상이 되는 차다: 자동차등, 그리고 법률 제15530호 부칙 제1조에 따라 자전거(2018. 9. 28.부터,
단서 제2호)와 노면전차(2019. 3. 28.부터, 제2호 괄호). 개인형 이동장치·건설기계는 따로 다루지 않는다. -/
def CoveredVehicle (w : World) : Prop :=
  w.vehicle = some .automobile ∨ w.vehicle = some .moped ∨
  (w.vehicle = some .tram ∧ SinceAmended w 20190328 15530 16037) ∨
  (w.vehicle = some .bicycle ∧ SinceAmended w 20180928 15530 16037)

/-- 차를 그 본래의 사용방법에 따라 사용했다(제2조 제26호).
[법리 launch] 시동만으로는 부족하고 발진조작을 마쳐야 한다. 차가 고장·결함으로 애초부터 객관적으로 발진할 수 없었으면
발진조작을 마쳤다고 볼 수 없다(2017도10815).
자율주행시스템 사용은 2022. 4. 20.부터 운전이다(제2조 제26호, 법률 제18491호 부칙 제1조). -/
def Driving (w : World) : Prop :=
  w.operation = some .drove ∨ (w.operation = some .launched ∧ w.unableToLaunch = false) ∨
  (w.operation = some .autonomousUse ∧ SinceAmended w 20220420 18491 19158)

/-- [법리 closed_premises] 특정인들 또는 그들과 관련된 특정한 용건이 있는 사람들만 쓸 수 있고 자주적으로 관리되는 곳은
불특정 다수의 통행을 위하여 공개된 장소가 아니어서 도로가 아니다(96도1848, 99도2127, 97누20755). -/
def ClosedPremises (w : World) : Prop := w.usersLimited = true ∧ w.selfManaged = true

/-- 구역이 불특정 다수의 통행을 위하여 공개된 장소인 도로다(제2조 제1호). -/
def OpenPlace (w : World) : Prop := w.openToPublic ∧ ¬ ClosedPremises w

/-- 도로에서 운전했다(제2조 제1호, 제26호).
[법리 partly_on_road] 차의 일부라도 주차장을 벗어나 도로에 들어서면 도로에서 운전한 것이다(92도2901, 2007도678).
[법리 street_parking] 차 전부가 노상주차장 안에 있으면 도로에서 운전한 것이 아니다(92도2901, 97도1841). -/
def OnRoad (w : World) : Prop :=
  w.place = some .road ∨ w.place = some .partlyOnRoad ∨ (w.place = some .premises ∧ OpenPlace w)

/-- 장소 요건: 도로 외의 곳이 포함되는 시기이거나 도로에서 운전했다. -/
def PlaceOk (w : World) : Prop := OffRoadIncluded w ∨ OnRoad w

/-- 대상이 되는 차를 운전한 사람이다(제44조 제1항·제2항의 '운전', '운전자').
[법리 refusal_needs_road] 운전한 곳이 도로가 아니어서 제1항의 음주운전 금지를 위반했다고 볼 여지가 없으면(도로 외의 곳이
포함되기 전) 음주측정거부죄도 성립하지 않는다(99도2127, 97누20755). -/
def Driver (w : World) : Prop := CoveredVehicle w ∧ Driving w ∧ PlaceOk w

/-! ## 음주운전: 제44조 제1항·제4항, 제148조의2 (구 제41조 제1항, 구 시행령 제31조, 구 제109조 제2호, 구 제107조의2 제1호, 제150조 제1호) -/

/-- [법리 later_reading] 운전한 때가 농도의 상승기인지 하강기인지 확정할 수 없으면, 운전을 마치고 상당한 시간이 지나 잰 수치
(또는 거기서 되돌려 셈한 값) `r`이 기준치 `t`를 약간 넘더라도 운전 당시에 기준치를 넘었다고 단정할 수 없다
(2013도6285, 2013도10436, 2014도3360, 2024도11906). 세 요건은 대법원이 실제로 그렇게 본 범위까지만 수로 옮겼다.
* [법리 rising_open] 마지막 음주 뒤 90분 안에 운전을 마쳤으면 상승기인지 하강기인지 확정할 수 없다. 음주 뒤 30분~90분 사이에
  최고치에 이른다는 일반적 기준을 피고인에게 유리하게 적용한 것이다(2001도1929의 90분, 2024도11906).
* [법리 late_gap] 운전을 마치고 21분이 지나 잰 것도 여기에 든다(2005도6368. 2013도6285는 35분).
* [법리 slight_excess] 기준치 0.05%에 0.054%는 근소하게 넘은 것이다(2001도1929).
* [법리 slight_excess_other] 다른 기준치에서는 0.004%와 기준치의 8% 가운데 작은 쪽까지만 근소하다고 본다(2013도6285의 0.2%에 0.201%,
  2024도11906의 0.03%에 0.031%). 이 범위를 그대로 말한 판결은 없다. -/
def LateShort (w : World) (r t : Nat) : Prop :=
  (∃ d, w.sinceDrink = some d ∧ d ≤ 90) ∧ (∃ g, w.sinceDrive = some g ∧ 21 ≤ g) ∧ r ≤ t + 4 ∧ 50 * r ≤ 54 * t

/-- [법리 retro_margin] 가장 유리한 감소치(시간당 0.008%)로 되돌려 셈해도, 기준치를 넘는 몫이 10분 동안의 감소치에 못 미치면
운전 시각을 10분 단위로 특정하는 데서 오는 오차 때문에 기준치를 넘었다고 단정할 수 없다(2002도6762의 2분 30초,
2005도3904의 7분 30초). 양변은 1/60000%로 잰다. -/
def RetroShort (w : World) (r t : Nat) : Prop :=
  ∃ m, w.sinceDrive = some m ∧ 60 * r + 8 * m < 60 * t + 80

/-- 여러 사정을 종합해 운전 당시의 농도가 `t` 이상이었다고 볼 수 있다. -/
def Enough (w : World) (t : Nat) : Prop := ∃ s, t ≤ s ∧ w.bacEnough s

/-- 농도를 판단한 바탕이 운전 당시 기준치 `t` 이상이었음을 증명한다.
* `later`: 상승기 법리(`LateShort`)에 걸리면 증명되지 않는다. 걸리지 않으면, [법리 prompt_reading] 운전을 마치고 지체 없이
  (12분 안에) 잰 수치는 특별한 사정이 없는 한 운전 당시의 농도로 보고(2018도6477, 2025도8137), 그 밖에는 여러 사정을 종합한다
  ([법리 bac_overall], 2013도6285).
* `retro`: 오차 법리(`RetroShort`)에 걸리지 않고 특별한 사정이 없으면 증명력이 충분하다([법리 widmark_favorable], 2004도8387,
  2001도2823).
* `widmark`: [법리 widmark_short] 계산값이 기준치에 못 미치면 증명되지 않는다(2008도5531, 2020도6417). 기준치 이상이면 피고인에게
  가장 유리한 수치를 넣었고 특별한 사정이 없어야 한다([법리 widmark_favorable]).
* `unrinsed`: [법리 unrinsed_breath] 입을 헹구지 않고 잰 수치만으로는 농도가 그와 같다고 단정할 수 없고 실제는 더 낮을 수 있으므로,
  수치가 기준치를 넘지 않으면 기준치 이상이었음이 증명되지 않는다(2005도7034, 2009도1856).
* `objected`: [법리 blood_request] 호흡측정 결과를 알린 때부터 상당한 시간(일응 30분)이 지나 채혈을 요구한 것은 정당한 요구가 아니어서,
  채혈하지 않았어도 호흡측정 결과만으로 증명할 수 있다. 그 안의 정당한 요구를 거절했으면 증명할 수 없다(2001도7121, 2008도2170).
* `withOther`: 바탕이 된 자료로 증명되거나, 다른 자료가 기준치 이상이고 그것을 믿을 수 있어야 한다. [법리 blood_preferred] 혈액 측정치와
  호흡측정치가 다르면 혈액검사 결과를 믿지 못할 특별한 사정이 없는 한 혈액 측정치를 바탕으로 삼는다(2013도6285, 2003도6905). -/
def Proves (w : World) (t : Nat) : Bac → Prop
  | .found b => t ≤ b
  | .later r => ¬ LateShort w r t ∧
      (((∃ g, w.sinceDrive = some g ∧ g ≤ 12) ∧ t ≤ r ∧ ¬ w.bacDoubt) ∨ Enough w t)
  | .retro r => (∃ m, w.sinceDrive = some m ∧ 60 * t ≤ 60 * r + 8 * m) ∧ ¬ RetroShort w r t ∧ ¬ w.bacDoubt
  | .widmark r fav => t ≤ r ∧ ((fav = true ∧ ¬ w.bacDoubt) ∨ Enough w t)
  | .unrinsed r => t < r ∧ Enough w t
  | .objected r => (∃ a, w.bloodAsk = some a ∧ 30 ≤ a) ∧ t ≤ r ∧ ¬ w.bacDoubt
  | .withOther e b => Proves w t e ∨ (t ≤ b ∧ w.otherOk)

/-- 운전 당시의 농도가 `t`(1/1000%) 이상이었음이 인정된다. -/
def BacAtLeast (w : World) (t : Nat) : Prop := ∃ e, w.bac = some e ∧ Proves w t e

/-- 운전 당시 술에 취한 상태(기준치 이상)였음이 인정된다(제44조 제4항, 구 시행령 제31조). -/
def OverLimit (w : World) : Prop :=
  (Std05 w ∧ BacAtLeast w 50) ∨ (Std03 w ∧ BacAtLeast w 30)

/-- 음주운전죄의 구성요건을 갖췄다: 술에 취한 상태에서 대상이 되는 차를 운전했다. -/
def DrunkDriving (w : World) : Prop := Driver w ∧ OverLimit w

/-- 농도별 법정형 구간 `t`(1/1000%)가 그 시기에 있다.
0.2%: 제148조의2 제2항 제1호(법률 제10790호)·제3항 제1호(제16037호). 0.1%: 제2항 제2호(제10790호, 2019. 6. 24.까지).
0.08%: 제3항 제2호(제16037호). -/
def TierInForce (w : World) (t : Nat) : Prop :=
  (t = 200 ∧ Since2011 w) ∨ (t = 100 ∧ Era2011 w) ∨ (t = 80 ∧ Std03 w)

/-- 운전 당시 농도가 구간 하한 `t` 이상이었음이 인정된다. 구간의 상한("0.2퍼센트 미만" 등)은 보지 않는다.
`Tier w 100`은 "적어도 0.1% 이상 구간"이라는 뜻이고, 0.2% 이상이어도 참이다.
제148조의2의 농도별 형(법률 제10790호 제2항, 2011. 12. 9. 시행 / 제16037호 제3항, 2019. 6. 25. 시행)은 "자동차등"
운전자에게, 제15530호(노면전차 2019. 3. 28.)부터는 "자동차등 또는 노면전차" 운전자에게 정한 것이다. 자전거 음주운전은
2018. 9. 28.부터 제156조 제11호(제15530호 부칙 제1조 제2호)의 단일한 법정형이라 구간이 없다. 그래서 어느 시기에도
자전거에는 서지 않는다. 차의 종류를 말하지 않은 세계에서는 긍정이 서지 않는다. -/
def Tier (w : World) (t : Nat) : Prop :=
  TierInForce w t ∧ w.vehicle ≠ some .bicycle ∧ BacAtLeast w t

/-! ## 음주측정거부: 제44조 제2항, 제148조의2 (구 제41조 제2항, 구 제109조 제3호, 구 제107조의2 제2호, 제150조 제2호) -/

/-- [법리 sensor_alone] 음주감지기에서 음주반응이 나왔다는 것만으로는 0.05% 이상의 술에 취한 상태에 있다고 인정할 만한 상당한
이유가 있다고 볼 수 없다. 감지기는 0.02%부터 반응하기 때문이다(2001도5987, 2002도6632). 기준이 0.05%인 시기에, 일제단속에서
적발되었고(운전 행태의 이상이 없고) 외관에도 취한 징후가 없던 경우로 좁혔다. -/
def SensorOnly (w : World) : Prop :=
  Std05 w ∧ w.checkpoint = true ∧ w.sensorPositive = true ∧ w.looksSober = true

/-- 술에 취한 상태에 있다고(술에 취한 상태에서 운전하였다고) 인정할 만한 상당한 이유가 있다. -/
def Suspicion (w : World) : Prop := w.suspicion ∧ ¬ SensorOnly w

/-- 벌칙 조문이 정한 주체다.
* 구 제109조 제3호: 제41조 제1항에 해당하는 술에 취한 상태에 있는 자.
  [법리 art109_subject] 대통령령이 정한 한계수치 이상의 알코올을 체내에 보유한 자를 말한다(89도2014).
* 구 제107조의2 제2호 이후: 술에 취한 상태에 있다고 인정할 만한 상당한 이유가 있는 사람. -/
def RefusalSubject (w : World) : Prop :=
  (Art109Era w ∧ OverLimit w) ∨ (SuspicionEra w ∧ Suspicion w)

/-- 제44조 제2항(구 제41조 제2항)의 측정 사유가 있다: 교통안전과 위험방지의 필요, 또는(1995. 7. 1. 이후)
술에 취한 상태에서 운전하였다고 인정할 만한 상당한 이유.
[법리 evidence_request] 1995. 7. 1. 전에는 이미 끝난 음주운전의 증거 확보를 위한 측정 요구는 이 조항의 측정이 아니다(92도3402, 94도2172). -/
def RequestGround (w : World) : Prop :=
  w.safetyNeed ∨ (SuspicionGround w ∧ Suspicion w)

/-- 호흡측정기가 작동하는 데 필요한 호흡유량에 피고인의 폐활량이 못 미친다. -/
def LungShort (w : World) : Prop := ∃ n m, w.flowNeeded = some n ∧ w.flowMax = some m ∧ m < n

/-- 신체 이상 등으로 호흡측정기에 의한 측정이 불가능하거나 심히 곤란하다. 폐활량이 측정기에 필요한 호흡유량에 못 미치면 불가능하다. -/
def UnableToBlow (w : World) : Prop := w.unableToBlow ∨ LungShort w

/-- 경찰공무원의 측정에 응하지 않았다.
* 제44조 제2항의 측정은 호흡조사다. [법리 breath_only] 혈액 채취 요구에 응하지 않은 것은 측정 불응이 아니다(2010도2935).
* [법리 pretend] 거듭된 요구에도 숨을 부는 시늉만 계속해 수치가 나오지 않게 한 것은 불응이다(99도5210, 2002도4220).
  그런 소극적 거부는 일정 시간 계속 반복되어야 한다(2013도8481). [법리 unable_to_blow] 신체 이상 등으로 호흡측정이
  불가능하거나 심히 곤란하면 불응이 아니다(2002도4220, 2005도7125, 2010도2935).
* [법리 sensor] 음주감지기 시험을 명시적으로 거부해 측정에 응할 의사가 없음을 객관적으로 명백하게 나타냈으면 불응이다(2017도5115, 2016도16121). -/
def NotComplied (w : World) : Prop :=
  (w.request = some .breathalyzer ∧
    (w.response = some .refused ∨ (w.response = some .insufficient ∧ w.repeated = true ∧ ¬ UnableToBlow w))) ∨
  (w.request = some .sensor ∧ w.response = some .refused ∧ w.refusalClear)

/-- 음주측정거부죄의 본문 요건을 갖췄다. 불처벌 사유(`RefusalExcepted`)는 여기에 넣지 않는다. -/
def Refusal (w : World) : Prop :=
  Driver w ∧ RefusalSubject w ∧ RequestGround w ∧ NotComplied w

/-- [법리 unlawful_arrest] 위법한 체포 상태에서 이루어진 측정 요구는 위법하고, 거기에 응하지 않아도 처벌할 수 없다
(2004도8404, 2012도11162, 2013도8481). -/
def RequestUnlawful (w : World) : Prop :=
  w.inCustody = true ∧ ¬ w.custodyLawful

/-- [법리 refusal_clear] 측정에 응할 의사가 없음이 객관적으로 명백하지 않으면 불응이 아니다(2013도8481, 2016도16121).
명시적 거부가 일시적인 것에 그친 경우와, 숨을 부는 시늉 등 소극적 거부가 일정 시간 계속 반복되지 않은 경우를 모두 말한다. -/
def Momentary (w : World) : Prop :=
  (w.response = some .refused ∨ w.response = some .insufficient) ∧ ¬ w.refusalClear

/-- [법리 unable_to_blow] 신체 이상 등으로 호흡측정기에 의한 측정이 불가능하거나 심히 곤란하면, 호흡측정기에 의한 측정에
응하지 않았어도 측정 불응이 아니다(2002도4220, 2005도7125, 2010도2935).
숨을 충분히 불지 못한 경우는 `NotComplied`가 이미 가르고, 여기서는 측정을 거부한 경우까지 담는다. -/
def BreathImpossible (w : World) : Prop :=
  w.request = some .breathalyzer ∧ UnableToBlow w

/-- 판례가 정한 음주측정거부죄 불처벌 사유에 해당한다. -/
def RefusalExcepted (w : World) : Prop := RequestUnlawful w ∨ Momentary w ∨ BreathImpossible w

/-! ## 재범 가중: 제148조의2 제1항 -/

/-- 가중처벌 조항이 정한 위반 전력이 있다.
* 법률 제10790호 제148조의2 제1항 제1호: 제44조 제1항을 2회 이상 위반한 사람.
* 법률 제16037호·제17371호 제148조의2 제1항: 제44조 제1항 또는 제2항을 2회 이상 위반한 사람(이번 위반을 포함해 센다).
* [법리 prior_before_law] 개정법 시행 전의 위반도 포함한다(2012도10269, 2020도7154).
  [법리 prior_expired] 형이 실효되거나 사면된 전과도 포함한다(2012도10269).
  [법리 prior_unconvicted] 형의 선고나 유죄 확정판결이 없어도 위반 사실이 인정되면 된다(2018도11378, 2018도6870).
  [법리 prior_juvenile] 소년보호처분을 받은 전력도 포함한다(2018도6870).
법률 제19158호(2023. 4. 4. 시행) 이후의 "형이 확정된 날부터 10년 내" 요건은 `TenYearPrior`로 미정이다.
그 시기에는 전과 횟수와 무관하게 `RepeatSubject`가 `TenYearPrior`와 같아진다. -/
def RepeatSubject (w : World) : Prop :=
  (Era2011 w ∧ ∃ n, w.priorDrunk = some n ∧ 2 ≤ n) ∨
  ((Era16037 w ∨ Era17371 w ∨ (Since19158 w ∧ TenYearPrior w)) ∧
    ((∃ n, w.priorDrunk = some n ∧ 1 ≤ n) ∨ (∃ n, w.priorRefusal = some n ∧ 1 ≤ n) ∨ Since19158 w))

/-- 가중처벌 조항의 요건을 갖췄다. 2011년 판은 다시 제44조 제1항을 위반한 때만, 2019년 판부터는 제2항 위반도 포함한다.
제148조의2 제1항은 자전거에는 미치지 않는다. -/
def Repeat (w : World) : Prop :=
  RepeatSubject w ∧ w.vehicle ≠ some .bicycle ∧ (DrunkDriving w ∨ ((Era16037 w ∨ Era17371 w ∨ Since19158 w) ∧ Refusal w))

/-- 헌법재판소 위헌결정으로 소급해 효력을 잃은 부분이 적용되어 공소가 제기되었다(헌법재판소법 제47조 제3항).
* 헌재 2021. 11. 25. 2019헌바446 등: 법률 제16037호 판 제148조의2 제1항 중 '제44조 제1항을 2회 이상 위반한 사람' 부분(2021도12856).
* 헌재 2022. 5. 26. 2021헌가30 등: 법률 제17371호 판 제148조의2 제1항 중 '제44조 제1항 또는 제2항을 1회 이상 위반한
  사람으로서 다시 같은 조 제1항을 위반한 사람' 부분(2022도32).
이 영역 판결문이 적은 결정만 옮겼다. 그 밖의 위헌결정은 다루지 않는다. -/
def RepeatVoid (w : World) : Prop :=
  (Era16037 w ∧ w.repeatPart = some .drunkAfterDrunk) ∨
  (Era17371 w ∧ (w.repeatPart = some .drunkAfterDrunk ∨ w.repeatPart = some .drunkAfterRefusal))

/-! ## 규칙에 관한 일반 정리 -/

/-- 0.05% 기준 시기에 인정 농도가 50 이상이면 술에 취한 상태다. -/
theorem overLimit_of_std05 (w : World) (b : Nat) (hs : Std05 w) (hb : w.bac = some (.found b)) (h : 50 ≤ b) :
    OverLimit w := Or.inl ⟨hs, _, hb, h⟩

/-- 바탕이 기준치를 증명하지 못하면 그 농도는 인정되지 않는다. -/
theorem not_bacAtLeast (w : World) (t : Nat) (e : Bac) (hb : w.bac = some e) (h : ¬ Proves w t e) :
    ¬ BacAtLeast w t := by
  intro ⟨e', he, hp⟩
  rw [hb] at he
  cases he
  exact h hp

/-- 상승기 법리에 걸리는 수치로는 그 농도가 인정되지 않는다. -/
theorem not_bacAtLeast_of_late (w : World) (r t : Nat) (hb : w.bac = some (.later r)) (h : LateShort w r t) :
    ¬ BacAtLeast w t := not_bacAtLeast w t _ hb fun p => p.1 h

/-- 바탕이 된 자료로도, 다른 자료로도 증명되지 않으면 그 농도는 인정되지 않는다. -/
theorem not_bacAtLeast_of_both (w : World) (t b : Nat) (e : Bac) (hb : w.bac = some (.withOther e b))
    (h : ¬ Proves w t e) (ho : ¬ (t ≤ b ∧ w.otherOk)) : ¬ BacAtLeast w t :=
  not_bacAtLeast w t _ hb fun p => p.elim h ho

/-- 0.05% 기준 시기에 0.05%가 인정되지 않으면 음주운전죄는 성립하지 않는다. -/
theorem not_drunk_of_std05 (w : World) (hn : ¬ Std03 w) (h : ¬ BacAtLeast w 50) : ¬ DrunkDriving w := by
  intro ⟨_, ho⟩
  cases ho with
  | inl h5 => exact h h5.2
  | inr h3 => exact hn h3.1

/-- 0.03% 기준 시기에 0.03%가 인정되지 않으면 음주운전죄는 성립하지 않는다. -/
theorem not_drunk_of_std03 (w : World) (hn : ¬ Std05 w) (h : ¬ BacAtLeast w 30) : ¬ DrunkDriving w := by
  intro ⟨_, ho⟩
  cases ho with
  | inl h5 => exact hn h5.1
  | inr h3 => exact h h3.2

/-- 술에 취한 상태가 인정되지 않으면 음주운전죄는 성립하지 않는다. -/
theorem not_drunk_of_not_over (w : World) (h : ¬ OverLimit w) : ¬ DrunkDriving w :=
  fun d => h d.2

/-- 운전이 아니면 음주운전죄는 성립하지 않는다. -/
theorem not_drunk_of_not_driving (w : World) (h : ¬ Driving w) : ¬ DrunkDriving w :=
  fun d => h d.1.2.1

/-- 장소 요건이 빠지면 음주운전죄는 성립하지 않는다. -/
theorem not_drunk_of_not_place (w : World) (h : ¬ PlaceOk w) : ¬ DrunkDriving w :=
  fun d => h d.1.2.2

/-- 운전자가 아니면 음주측정거부죄는 성립하지 않는다. -/
theorem not_refusal_of_not_driver (w : World) (h : ¬ Driver w) : ¬ Refusal w :=
  fun r => h r.1

/-- 장소 요건이 빠지면 음주측정거부죄는 성립하지 않는다. -/
theorem not_refusal_of_not_place (w : World) (h : ¬ PlaceOk w) : ¬ Refusal w :=
  fun r => h r.1.2.2

/-- 벌칙 조문의 주체가 아니면 음주측정거부죄는 성립하지 않는다. -/
theorem not_refusal_of_not_subject (w : World) (h : ¬ RefusalSubject w) : ¬ Refusal w :=
  fun r => h r.2.1

/-- 측정 사유가 없으면 음주측정거부죄는 성립하지 않는다. -/
theorem not_refusal_of_not_ground (w : World) (h : ¬ RequestGround w) : ¬ Refusal w :=
  fun r => h r.2.2.1

/-- 측정에 응하지 않은 것이 아니면 음주측정거부죄는 성립하지 않는다. -/
theorem not_refusal_of_complied (w : World) (h : ¬ NotComplied w) : ¬ Refusal w :=
  fun r => h r.2.2.2

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  actDate := none
  lawBefore := none
  penalty := none
  vehicle := none
  operation := none
  unableToLaunch := false
  place := none
  bac := none
  sinceDrink := none
  sinceDrive := none
  bloodAsk := none
  request := none
  response := none
  repeated := false
  flowNeeded := none
  flowMax := none
  checkpoint := false
  sensorPositive := false
  looksSober := false
  inCustody := false
  usersLimited := false
  selfManaged := false
  priorDrunk := none
  priorRefusal := none
  repeatPart := none
  bacEnough := fun _ => False
  bacDoubt := False
  otherOk := False
  safetyOnlyLaw := False
  suspicion := False
  safetyNeed := False
  custodyLawful := True
  refusalClear := True
  unableToBlow := False
  openToPublic := False
  citesArt41 := false
  unmarkedDate := 0

end VJK.Crim.DrunkDriving
