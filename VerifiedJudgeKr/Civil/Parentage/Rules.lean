import VerifiedJudgeKr.Basic

/-!
# 친생부인·인지청구·혼인취소·입양취소의 기간: 민법 제844조·제847조·제862~865조, 제816~823조, 제884~896조 (명제 규칙)

조문 원문은 싣지 않는다. 버전과 부칙은 `docs/parent847/versions.md`, 법리와 출처 판결은 `docs/parent847/rules.json`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 소를 낸 날, 사망한 날, 사망을 안 날, 혼인·이혼한 날, 별거의 모습 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 이해관계, 취소사유 해당처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`). 판례 법리에서 온 것은 `[법리]`로 표시한다.

"기간을 지켰다"(`Timely`)와 "기간이 지났다"(`Untimely`)는 각각 적극적인 사실에서만 선다. 판결문에 날짜가 없으면
둘 다 끌어낼 수 없다. 추정이 미친다(`Presumed`)와 미치지 않는다(`PresumptionOff`)도 같다.

## 다루지 않는 것

이혼 재산분할·위자료, 상속(제1014조 포함), 의용민법(1960. 1. 1. 전 제소), 성년후견과 친생부인(제848조),
유언에 의한 부인(제850조), 인지의 취소(제861조), 소권 남용·실효.
1997. 3. 27.~2005. 3. 30.에 낸 친생부인의 소는 기간 규정의 적용이 중지되어 있던 때라 어느 쪽도 끌어내지 않는다.
-/

namespace VJK.Civil.Parentage

/-! ## 원자 사실의 어휘 -/

/-- 소의 종류(사실: 청구취지). -/
inductive Suit
  /-- 친생부인의 소(제846조·제847조). -/
  | denial
  /-- 인지청구의 소(제863조·제864조). -/
  | recognition
  /-- 구 호적 없이 사망한 독립유공자의 가족관계 등록 창설을 이유로 한 인지청구
  (독립유공자예우에 관한 법률 제4조의2). 기산 사실은 등록 창설이다. -/
  | recognitionPatriot
  /-- 인지에 대한 이의의 소(제862조). -/
  | recogObjection
  /-- 친생자관계부존재확인의 소(제865조). -/
  | nonParentage
  /-- 친생자관계존재확인의 소(제865조). -/
  | parentage
  /-- 양친자관계존부확인의 소. -/
  | adoptive
  /-- 과거의 사실상혼인관계존부확인의 소. -/
  | deFactoMarriage
  /-- 혼인취소의 소. -/
  | marriageCancel
  /-- 입양취소의 소. -/
  | adoptionCancel
  /-- 인지무효확인의 소(가사소송법 제2조 제1항 가류). 기간을 정한 조문을 이 규칙은 두지 않는다. -/
  | recogVoid
  deriving Repr, DecidableEq

/-- 소를 낸 사람(사실). -/
inductive Plaintiff
  /-- 자의 출생 당시 모의 남편(호적·등록부상 부). -/
  | husband
  /-- 자의 생모인 처. -/
  | motherWife
  /-- 부(夫)가 뒤에 재혼한 처(자의 생모가 아니다). -/
  | laterWife
  /-- 중혼인 혼인보다 먼저 혼인한 배우자(전혼의 배우자). 중혼 취소의 소에만 쓴다. -/
  | priorSpouse
  /-- 부 또는 처의 직계존속·직계비속. -/
  | lineal
  /-- 그 친자관계의 자. -/
  | child
  /-- 부 또는 처의 성년후견인(제848조. 규칙은 다루지 않는다). -/
  | guardian
  /-- 유언집행자(제850조. 규칙은 다루지 않는다). -/
  | executor
  /-- 그 밖의 제3자. -/
  | third
  deriving Repr, DecidableEq

/-- 피고(사실). -/
inductive Defendant
  /-- 검사. -/
  | prosecutor
  /-- 그 신분관계의 살아 있는 당사자(부·모·자·배우자). -/
  | livingParty
  /-- 신분관계의 당사자가 아닌 사람(상속인 등). -/
  | outsider
  deriving Repr, DecidableEq

/-- 자의 포태에 관한 사실. -/
inductive Conception
  /-- 처가 혼인 중에 포태했다. 제3자의 정자로 인공수정했다고 적혔으면 `donorInMarriage`로 옮긴다. -/
  | inMarriage
  /-- 처가 혼인 중에 제3자의 정자로 인공수정(시험관시술 포함)하여 포태했다. -/
  | donorInMarriage
  /-- 호적·등록부상 처가 낳은 자가 아니다(다른 여자가 낳았다). -/
  | notByWife
  /-- 모가 혼인하지 않은 때 포태했고, 제844조 제2항(혼인 성립 200일 후)·제3항(종료 뒤 300일 이내)의 출생도 아니다. -/
  | outOfWedlock
  deriving Repr, DecidableEq

/-- 포태할 무렵 부부의 생활(사실). -/
inductive Living
  /-- 동거했다. -/
  | together
  /-- 따로 살았으나 가끔이라도 만났다. -/
  | apartMeeting
  /-- 한쪽이 장기간 해외에 나가 있었다. -/
  | abroad
  /-- 사실상 이혼하여 별거하고 있었다. -/
  | deFactoDivorced
  /-- 별거하며 왕래가 없었다. -/
  | apartNoContact
  /-- 동거의 결여에 관한 주장·증명이 없다고 법원이 적었다. -/
  | noneShown
  deriving Repr, DecidableEq

/-- 혼인·입양의 취소사유(사실: 원고가 내세운 사유). -/
inductive Ground
  /-- 중혼(제810조). -/
  | bigamy
  /-- 혼인 당시 악질 기타 중대사유를 알지 못함(제816조 제2호). -/
  | grave
  /-- 사기에 의한 혼인(제816조 제3호). -/
  | fraud
  /-- 강박에 의한 혼인(제816조 제3호). -/
  | duress
  /-- 근친혼(제809조). -/
  | kinship
  /-- 입양: 동의·허가 위반 등 제894조가 드는 사유. -/
  | adoptConsent
  /-- 입양 당시 악질 기타 중대사유를 알지 못함(제884조 제1항 제2호). -/
  | adoptGrave
  /-- 사기에 의한 입양(제884조 제1항 제3호). -/
  | adoptFraud
  /-- 강박에 의한 입양(제884조 제1항 제3호). -/
  | adoptDuress
  deriving Repr, DecidableEq

/-- 한 쟁점(원고 한 사람의 한 청구)의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 소
  suit : Option Suit
  plaintiff : Option Plaintiff
  defendant : Option Defendant
  /-- 혼인·입양 취소의 소에서 내세운 사유. -/
  ground : Option Ground
  /-- 소를 낸 날의 하한(이 날 전에는 내지 않았다). 날짜가 정확하면 `filedBy`와 같은 값. -/
  filedFrom : Option Date
  /-- 소를 낸 날의 상한(늦어도 이 날에는 냈다). -/
  filedBy : Option Date
  -- 기간의 기산점에 관한 사실
  /-- 기산 사실 자체가 생긴 날: 사망일(피고가 될 사람이 여럿이면 마지막 사망일), 취소사유가 생긴 날. -/
  eventOn : Option Date
  /-- 기산 사실을 안 날의 하한(이 날 전에는 몰랐다). 제847조에서는 부인할 사유, 제864조·제865조에서는 사망,
  취소의 소에서는 취소사유(사기)를 안 날, 강박이면 강박을 면한 날이다. -/
  knownFrom : Option Date
  /-- 기산 사실을 안 날의 상한(늦어도 이 날에는 알았다). -/
  knownBy : Option Date
  /-- 원고가 자의 출생을 안 날의 하한(개정 전 제847조의 기산점). -/
  birthKnownFrom : Option Date
  /-- 원고가 자의 출생을 안 날의 상한. -/
  birthKnownBy : Option Date
  /-- 원고가 성년이 된 날. -/
  adultOn : Option Date
  /-- 원고가 살아 있었다고 인정된 어느 날. -/
  aliveOn : Option Date
  /-- 원고가 (성년 전에) 신분행위를 할 의사능력을 갖춘 날. -/
  capableOn : Option Date
  /-- 원고가 미성년인 동안 법정대리인이 그 소를 냈다/내지 않았다. -/
  repSued : Option Bool
  /-- 제851조의 요건: 부가 자의 출생 전에 사망했거나, 부 또는 처가 제847조 제1항의 기간 안에 사망했다. -/
  spouseDiedInTime : Option Bool
  /-- 기간의 말일이 토요일·공휴일이 아니었다고 판결문이 적었다. -/
  endNotHoliday : Bool
  /-- 법원이 개정 전 제847조 제1항(출생을 안 날부터 1년)을 시행 중인 법으로 적용했다. -/
  old847Applied : Bool
  -- 친생추정
  marriedOn : Option Date
  /-- 혼인관계가 끝난 날(이혼·사망). -/
  marriageEnded : Option Date
  /-- 자의 출생일 무렵까지 혼인이 끝나지 않았다. -/
  marriedAtBirth : Bool
  childBorn : Option Date
  /-- 자를 낳은 사람이 그 처다. -/
  bornByWife : Bool
  conception : Option Conception
  /-- 처가 제3자의 정자로 인공수정하는 데 남편이 동의했는지. 적히지 않았으면 `none`이다. -/
  donorConsent : Option Bool
  living : Option Living
  /-- 부와 자 사이에 혈연관계가 없다고 인정되었다(추정의 요건이 아니다). -/
  geneticallyUnrelated : Bool
  /-- 친생추정을 깨뜨린 재판이 있는지: 친생부인의 확정판결, [법리] 잘못 받아들였더라도 확정된
  친생자관계부존재확인 심판(91므566). `some false`는 그런 것이 없다고 인정된 것이고, 적히지 않았으면 `none`이다.
  친생부인의 소에 의하지 않았다는 말만으로는 `some false`가 아니다(확정된 부존재확인 심판은 말하지 않는다). -/
  broken : Option Bool
  /-- 제854조의2 친생부인 허가, 또는 제855조의2 인지 허가와 그에 따른 신고. `none`은 적히지 않은 것,
  `some none`은 없다고 인정된 것, `some (some d)`는 날짜 `d`에 있은 것이다. -/
  permit : Option (Option Date)
  /-- 혼인 중의 자녀로 출생신고가 된 상태에서 위 허가를 청구했는지. -/
  registeredAsMarital : Option Bool
  -- 그 밖의 소송요건
  /-- 그 친자관계의 부(또는 모)와 자가 살아 있는지. -/
  parentAlive : Option Bool
  childAlive : Option Bool
  /-- 확인을 구하는 것이 혼인 외 출생자와 부(父) 사이의 관계인지. -/
  outOfWedlockFather : Bool
  /-- 부의 인지(유언·신고·재판)가 있었는지. -/
  recognized : Option Bool
  /-- 다투는 인지가 재판으로 된 것인지. -/
  recognizedByJudgment : Option Bool
  /-- 혼인 중 포태했는지(근친혼의 취소권 소멸, 개정 제820조). -/
  pregnantInMarriage : Option Bool
  /-- 혼인 중 자를 출생했는지(개정 전 제820조). 그 출생일은 `childBorn`에 적는다. -/
  bornInMarriage : Option Bool
  /-- 다투는 혼인을 신고할 때 당사자 한쪽의 전혼이 해소되지 않았다. 전혼을 해소한 이혼이 뒤에 취소되거나 무효로 확정된 경우는
  `priorDivorceUndone`에 적는다. -/
  priorMarriageSubsisting : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 제3자가 친생자관계의 존부에 관하여 이해관계를 가진다. -/
  interested : Prop
  /-- [평가] 내세운 취소사유에 해당한다. -/
  groundMet : Prop
  -- 2027-01에 더한 필드. 기본값은 모두 "모름"이다.
  /-- 민법 시행(1960. 1. 1.) 전에 양자로 할 뜻으로 신고한 날. -/
  adoptedOn : Option Date := none
  /-- 그 입양에 양자가 될 자의 부모 등의 동의를 얻었다고 볼 자료가 없다. -/
  adoptConsentLacking : Option Bool := none
  /-- 친생자가 아닌 자에 대해 인지신고를 한 날. -/
  recogReportedOn : Option Date := none
  /-- 신고 때 그 자가 미성년자였다. -/
  childMinor : Option Bool := none
  /-- 그 신고에 앞서 입양에 대한 가정법원의 허가를 받았는지. -/
  courtPermit : Option Bool := none
  -- 2027-01 강도 점검에서 더한 필드
  /-- 전혼을 해소한 이혼(재판·협의)이 뒤에 취소되거나 무효로 확정되었다. 그래서 전혼이 이어진 것으로 되는지는 규칙(`GroundMet`)이 말한다. -/
  priorDivorceUndone : Option Bool := none
  /-- 중혼을 한 당사자(두 혼인을 모두 한 사람)가 사망한 날. -/
  bigamistDied : Option Date := none
  /-- 자가 자기의 친생자로 추정받지 않는다는 전제에서 부(夫)가 그 친자관계를 다투어 소를 냈다. 어느 소로 볼지는 말하지 않는다. -/
  premiseUnpresumed : Option Bool := none

/-! ## 기간 계산: 민법 제157조·제159조·제160조·제161조

초일은 넣지 않으므로 안 날의 다음 날이 기산일이고, 연·월로 정한 기간은 최후의 연·월에서 기산일에 해당하는 날의
전날로 만료한다. 해당일이 없으면 그 달의 말일로 만료한다. -/

/-- 날짜의 일련번호(그레고리력). 날짜 사이의 일수 차이를 구하는 데만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def monthLen (y m : Nat) : Nat :=
  if m == 2 then (if isLeap y then 29 else 28)
  else if m == 4 || m == 6 || m == 9 || m == 11 then 30 else 31

/-- 다음 날. 기간의 기산일이다(초일 불산입). -/
def nextDay (d : Date) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  if d % 100 < monthLen y m then d + 1
  else if m < 12 then y * 10000 + (m + 1) * 100 + 1
  else (y + 1) * 10000 + 101

/-- 날짜 `s`에서 `n`개월 뒤의 해당일. 해당일이 없으면 그 다음 달 1일(말일의 다음 날). -/
def addMonths (s : Date) (n : Nat) : Date :=
  let t := s / 100 % 100 - 1 + n
  let y := s / 10000 + t / 12
  let m := t % 12 + 1
  if s % 100 ≤ monthLen y m then y * 10000 + m * 100 + s % 100
  else if m < 12 then y * 10000 + (m + 1) * 100 + 1
  else (y + 1) * 10000 + 101

/-- `k`에 기산 사실을 알았을 때 `n`개월 기간이 만료한 다음 날(이 날부터는 늦다). -/
def limit (k : Date) (n : Nat) : Date := addMonths (nextDay k) n

/-! ## 기간의 종류와 길이 -/

/-- 제소기간·제척기간의 종류. -/
inductive Clock
  /-- 제847조 제1항. -/
  | ground847
  /-- 제864조·제865조 제2항·제851조: 사망을 안 날부터 2년(2005. 3. 31. 전 1년). -/
  | death
  /-- 제862조: 인지 신고를 안 날부터 1년. -/
  | objection
  /-- 독립유공자예우에 관한 법률 제4조의2 제2항: 등록 창설을 안 날부터 2년. -/
  | patriot
  /-- 제822조: 6월. -/
  | grave
  /-- 제823조(제897조가 준용): 사기를 안 날부터 3월. -/
  | fraud
  /-- 제894조: 안 날부터 6월, 있은 날부터 1년. -/
  | adoptConsent
  /-- 제896조: 6월. -/
  | adoptGrave
  deriving Repr, DecidableEq

/-- 사망을 안 날부터 세는 기간의 만료 다음 날.
2005. 3. 31. 법률 제7427호가 1년을 2년으로 늘렸다. 부칙 제6조에 따라 시행 당시 1년이 지나지 않았으면 긴 쪽(2년)이고,
이미 지났으면 되살아나지 않는다. -/
def deathLimit (k f : Date) : Date :=
  if f < 20050331 then limit k 12
  else if limit k 12 ≤ 20050331 then limit k 12
  else limit k 24

/-- 개정 제847조 제1항(사유를 안 날부터 2년)의 만료 다음 날의 일련번호.
부칙 제3조 제2항: 1997. 3. 27.부터 2005. 3. 30.까지는 기간에 넣지 않는다.
부칙 제3조 제1항: 시행일부터 30일 이내에 만료되면 시행일부터 30일 이내에 낼 수 있다. 시행일은 오전 0시에 시작하므로
첫날을 넣어(제157조 단서) 2005. 4. 29.까지다.
1997. 3. 27. 전에 흐른 기간은 일수로 셈해 남은 일수를 2005. 3. 31.부터 잇는다(해석, `docs/parent847/rules_notes.md`). -/
def ground847Limit (k : Date) : Nat :=
  if 20050331 ≤ nextDay k then dayNum (limit k 24)
  else if 19970327 ≤ nextDay k then dayNum 20070331
  else if limit k 24 ≤ 19970327 then dayNum (limit k 24)
  else
    let rest := dayNum (limit k 24) - dayNum 19970327
    dayNum 20050331 + max rest 30

/-- 기산 사실을 `k`에 알았고 소를 `f`에 냈을 때, 기간이 만료한 다음 날의 일련번호.
제847조에서 2005. 3. 31. 전에 낸 소는 여기서 정하지 않는다(`OldDenialTimely`, `OldDenialUntimely`). -/
def limitDay (c : Clock) (k f : Date) : Option Nat :=
  match c with
  | .ground847 => if 20050331 ≤ f then some (ground847Limit k) else none
  | .death => some (dayNum (deathLimit k f))
  | .objection => some (dayNum (limit k 12))
  | .patriot => some (dayNum (limit k 24))
  | .grave | .adoptGrave | .adoptConsent => some (dayNum (limit k 6))
  | .fraud => some (dayNum (limit k 3))

/-- 어느 기간이 걸리는 소인가.
* 친생부인: 부 또는 처가 살아 있는 상대방에게 내면 제847조 제1항, 직계존·비속이 내면 제851조.
  상대방이 모두 사망해 검사에게 내는 소(제847조 제2항)는 첫 기간이 먼저 지난 경우의 처리가 조문에 없어 다루지 않는다.
* 인지청구·인지이의·친생자관계존부확인: 부 또는 모(당사자)가 사망하여 검사를 상대로 할 때만 제864조·제865조 제2항.
* [법리] 양친자관계·과거 사실혼관계의 존부확인도 검사를 상대로 하면 같은 기간을 유추적용한다(92므372, 81므76, 94므1447). -/
def clockOf (w : World) : Option Clock :=
  match w.suit with
  | some .denial =>
    match w.plaintiff with
    | some .husband | some .motherWife => if w.defendant = some .livingParty then some .ground847 else none
    | some .lineal => some .death
    | _ => none
  | some .recognition => if w.defendant = some .prosecutor then some .death else none
  | some .recognitionPatriot => some .patriot
  | some .recogObjection =>
    if w.defendant = some .prosecutor then some .death
    else if w.defendant = some .livingParty then some .objection else none
  | some .nonParentage | some .parentage | some .adoptive | some .deFactoMarriage =>
    if w.defendant = some .prosecutor then some .death else none
  | some .marriageCancel =>
    match w.ground with
    | some .grave => some .grave
    | some .fraud | some .duress => some .fraud
    | _ => none
  | some .adoptionCancel =>
    match w.ground with
    | some .adoptConsent => some .adoptConsent
    | some .adoptGrave => some .adoptGrave
    | some .adoptFraud | some .adoptDuress => some .fraud
    | _ => none
  | some .recogVoid => none
  | none => none

/-! ## 기산점 -/

/-- 기산점이 `d`보다 이르지 않다.
* 안 날의 하한, 또는 기산 사실이 생긴 날(생기기 전에는 알 수 없다).
* [법리] 자가 사망을 알았더라도 신분행위를 할 의사능력이 있어야 기간이 흐른다(77므7).
* [법리] 미성년인 동안 법정대리인이 인지청구의 소를 내지 않았으면 성년이 된 뒤부터 센다(2021므13279).
  이 두 법리는 자의 인지청구에만 쓴다. -/
def StartNotBefore (w : World) (d : Date) : Prop :=
  w.knownFrom = some d ∨ w.eventOn = some d ∨
  (w.suit = some .recognition ∧ w.plaintiff = some .child ∧
    ((w.capableOn = some d ∧ ∃ a, w.adultOn = some a ∧ d ≤ a) ∨ (w.repSued = some false ∧ w.adultOn = some d)))

/-- 기산점이 `d`보다 늦지 않다.
사망을 안 날부터 세는 소에서는 원고가 성년이 된 날이 더 늦으면 그날까지 본다. 성년이 된 날을 모르면
안 날(또는 그 전에 살아 있던 것이 인정된 날)부터 20년 뒤로 본다(그때 살아 있던 사람은 그 안에 성년이 된다). 말하지 않은 미성년 사정을 원고에게 불리하게
단정하지 않으려는 것이다. 성년이 된 뒤에도 의사능력이 없던 사람은 다루지 않는다.
제847조에서는 출생 전에 사유를 알았어도 출생일부터 센다(출생 전에는 소를 낼 수 없다. 해석).
[법리 death_known] 제864조·제865조 제2항의 "그 사망을 안 날"은 사망이라는 객관적 사실을 안 날이고, 친생자관계가 있음을 알았는지는 묻지 않는다(2014므4871). -/
def StartNotAfter (w : World) (c : Clock) (d : Date) : Prop :=
  ∃ u, w.knownBy = some u ∧
    (if c = .death ∨ c = .objection ∨ c = .patriot then
      (d = u + 200000 ∨ (∃ a, w.adultOn = some a ∧ d = max u a) ∨
        ∃ a, w.aliveOn = some a ∧ d = max u (a + 200000))
     else if c = .ground847 then ∃ b, w.childBorn = some b ∧ d = max u b
     else d = u)

/-! ## 기간을 지켰는지 -/

/-- 개정 전 제847조 제1항(1997. 3. 27. 적용중지 전): 출생을 안 날부터 1년 안에 냈다.
[법리] 자기의 자가 아님을 알았는지는 묻지 않는다(87므73). -/
def OldDenialTimely (w : World) : Prop :=
  w.suit = some .denial ∧ w.plaintiff = some .husband ∧ w.old847Applied = true ∧
  ∃ k f, (w.birthKnownFrom = some k ∨ w.childBorn = some k) ∧ w.filedBy = some f ∧
    f < 19970327 ∧ dayNum f < dayNum (limit k 12)

/-- 개정 전 제847조 제1항: 출생을 안 날부터 1년이 지나 냈다. -/
def OldDenialUntimely (w : World) : Prop :=
  w.suit = some .denial ∧ w.plaintiff = some .husband ∧ w.old847Applied = true ∧
  ∃ k f, w.birthKnownBy = some k ∧ w.filedFrom = some f ∧ w.filedBy = some f ∧
    f < 19970327 ∧ dayNum (limit k 12) + (if w.endNotHoliday then 0 else 14) ≤ dayNum f

/-- 기간 제한이 없는 소다.
* 인지청구는 부 또는 모가 살아 있으면 기간이 없다(제863조).
* 친생자관계존부확인도 살아 있는 당사자를 상대로 하면 기간이 없다(제865조 제1항).
  [법리 both_dead] 제3자가 낸 소에서 한쪽이 사망했어도 생존자를 상대로 하므로 같다(81므77, 87므7, 2003므2503).
  추정이 미쳐 이 소로 다툴 수 없는지는 `WrongAction`이 따로 말한다.
* [법리 bigamy_no_period] 중혼에는 취소권의 소멸을 정한 조문이 없다(92므907). 권리남용은 다루지 않는다. -/
def NoPeriod (w : World) : Prop :=
  ((w.suit = some .recognition ∨ w.suit = some .nonParentage ∨ w.suit = some .parentage) ∧
    w.defendant = some .livingParty) ∨
  (w.suit = some .marriageCancel ∧ w.ground = some .bigamy)

/-- 제소기간(제척기간) 안에 소를 냈다. 직계존·비속의 친생부인은 제851조의 요건도 갖추어야 한다. 기간의 제한이 없는 소도 여기에 든다. -/
def Timely (w : World) : Prop :=
  NoPeriod w ∨ OldDenialTimely w ∨
  ∃ c d f L, clockOf w = some c ∧ StartNotBefore w d ∧ w.filedBy = some f ∧
    limitDay c d f = some L ∧ dayNum f < L ∧
    (c = .adoptConsent → ∃ e, w.eventOn = some e ∧ dayNum f < dayNum (limit e 12)) ∧
    (w.suit = some .denial → w.plaintiff = some .lineal → w.spouseDiedInTime = some true)

/-- 제소기간(제척기간)이 지나 소를 냈다.
말일이 토요일·공휴일이면 만료가 미뤄지므로(제161조), 판결문이 말일이 공휴일이 아니라고 적지 않은 한
만료일부터 14일 안에 낸 소는 늦었다고 단정하지 않는다. -/
def Untimely (w : World) : Prop :=
  OldDenialUntimely w ∨
  (∃ c d f L, clockOf w = some c ∧ StartNotAfter w c d ∧ w.filedFrom = some f ∧
    limitDay c d f = some L ∧ L + (if w.endNotHoliday then 0 else 14) ≤ dayNum f) ∨
  (∃ e f, clockOf w = some .adoptConsent ∧ w.eventOn = some e ∧ w.filedFrom = some f ∧
    dayNum (limit e 12) + (if w.endNotHoliday then 0 else 14) ≤ dayNum f)

/-! ## 친생추정: 민법 제844조 -/

/-- 혼인 성립일부터 200일 후(제844조 제2항) 출생이고, 혼인 중이거나 혼인 종료일부터 300일 이내(제3항) 출생이다.
2018. 2. 1. 전에는 한 항(구 제2항)이었고 날수는 같다. 혼인 종료 뒤 300일 부분은 헌법재판소 2015. 4. 30. 2013헌마623
헌법불합치 결정 뒤에도 개정 때까지 추정이 미치는 것으로 둔다(계속 적용 명령은 이 저장소의 자료로 확인하지 못했다). -/
def BornInWindow (w : World) : Prop :=
  w.bornByWife = true ∧
  ∃ m b, w.marriedOn = some m ∧ w.childBorn = some b ∧ dayNum m + 200 < dayNum b ∧
    (w.marriedAtBirth = true ∨ ∃ e, w.marriageEnded = some e ∧ dayNum b ≤ dayNum e + 300)

/-- 처가 혼인 중에 포태한 자다(제844조 제1항). 직접 인정된 사실이거나 출생일로 추정된다(제2항·제3항). -/
def ConceivedInMarriage (w : World) : Prop :=
  (w.conception = some .inMarriage ∨ w.conception = some .donorInMarriage) ∨ BornInWindow w

/-- [법리] 제3자의 정자로 인공수정하여 포태했으면 남편이 동의했다(2016므2510 전원합의체, 2015르1490).
2016므2510은 남편이 동의로 임신·출산에 참여한 것을 친생추정을 적용하는 근거로 들고, 2015르1490은 동의한 경우에 한한다고 한다.
동의가 없거나 적히지 않은 때 추정이 미치는지는 정하지 않는다(추정도, 추정의 배제도 끌어내지 않는다). 2016므2510은 다른 명확한
증명이 없으면 동의가 있었던 것으로 볼 수 있고, 인공수정 자녀임을 알면서 친생자로 출생신고하는 등 친자관계를 공시·용인했으면
동의와 같이 취급한다고 했으나 그 길은 옮기지 않았다. -/
def DonorConsented (w : World) : Prop :=
  w.conception = some .donorInMarriage → w.donorConsent = some true

/-- [법리 presumption_scope] 동거의 결여로 처가 부의 자를 포태할 수 없음이 외관상 명백하다: 장기간 해외 체류, 사실상 이혼에 따른 별거,
왕래 없는 별거(82므59 전원합의체, 88므85, 2016므2510 전원합의체, 2021므13293).
가끔이라도 만난 별거는 들지 않는다(90므637). 혈연이 없다는 것만으로는 들지 않는다(2016므2510, 2021므13293). -/
def Apart (w : World) : Prop :=
  w.living = some .abroad ∨ w.living = some .deFactoDivorced ∨ w.living = some .apartNoContact

/-- 동거의 결여가 없다. [법리 burden_apart] 그런 사정의 주장·증명이 없으면 추정이 미친다(96므1663, 2000므292). -/
def NotApart (w : World) : Prop :=
  w.living = some .together ∨ w.living = some .apartMeeting ∨ w.living = some .noneShown

/-- 부의 친생자로 추정된다. 친생부인 판결이나 허가로 추정이 깨졌는지는 말하지 않는다. 그래서 이것만으로는
소가 허용되지 않는다는 결론이 나오지 않는다(91므566은 추정의 요건을 갖추고도 인지청구를 허용했다). 불허는 `WrongAction`이다. -/
def Presumed (w : World) : Prop := ConceivedInMarriage w ∧ NotApart w ∧ DonorConsented w

/-- 제854조의2·제855조의2의 허가(와 신고)로 추정이 미치지 않게 되었다. 혼인 종료일부터 300일 이내에 출생한 자이고
(제844조 제3항) 혼인 중의 자녀로 출생신고가 되어 있지 않아야 한다. 2018. 2. 1. 시행이며 부칙 제2조에 따라 그 전에 생긴
부모와 자녀의 관계에도 적용한다. -/
def LiftedByPermit (w : World) : Prop :=
  w.registeredAsMarital = some false ∧
  (∃ p, w.permit = some (some p) ∧ 20180201 ≤ p) ∧
  ∃ e b, w.marriageEnded = some e ∧ w.childBorn = some b ∧ dayNum e < dayNum b ∧ dayNum b ≤ dayNum e + 300

/-- 허가로 추정이 풀린 경우가 아님이 적힌 사실에서 드러난다: 허가가 없다고 인정되었거나, 혼인 중의 자녀로 출생신고가 된
상태였거나, 출생일이 혼인 종료 뒤 300일 이내가 아니다. 허가에 관해 아무것도 적히지 않았으면 서지 않는다. -/
def NotLifted (w : World) : Prop :=
  w.permit = some none ∨ w.registeredAsMarital = some true ∨
  ∃ e b, w.marriageEnded = some e ∧ w.childBorn = some b ∧ (dayNum b ≤ dayNum e ∨ dayNum e + 300 < dayNum b)

/-- 친생추정이 미치지 않는다. 처가 낳지 않은 자(`notByWife`)는 "처가 혼인 중에 포태한 자"(제844조 제1항)가 아니어서 추정의 요건이 처음부터
없다. [법리 not_by_wife] 99므1817은 생부모가 호적상 부모와 다름이 객관적으로 명백한 경우라고 말했다. [법리 final_judgment_breaks] 추정을
깨뜨린 재판이 확정되었으면 추정의 효력이 사라진다(91므566). -/
def PresumptionOff (w : World) : Prop :=
  w.conception = some .notByWife ∨ w.conception = some .outOfWedlock ∨ Apart w ∨
  w.broken = some true ∨ LiftedByPermit w

/-! ## 소송요건 -/

/-- [법리 denial_only, recognition_barred] 친생추정이 미치고 이를 깨뜨린 것이 없는데 친생자관계부존재확인이나 다른 사람을 상대로 한 인지청구를 했다.
이런 소는 부적법하다(부존재확인: 84므84, 84므109, 96므1663, 2000므292. 인지청구: 91므566, 99므1817).
추정을 깨뜨린 재판이 없다는 것과 허가로 풀리지 않았다는 것은 모두 적힌 사실에서 나와야 한다. -/
def WrongAction (w : World) : Prop :=
  (w.suit = some .nonParentage ∨ w.suit = some .recognition) ∧ Presumed w ∧ w.broken = some false ∧ NotLifted w

/-- 친생추정이 미치지 않아 친생부인의 소를 거치지 않고 다툴 수 있다. 다른 소송요건은 말하지 않는다. -/
def OpenAction (w : World) : Prop :=
  (w.suit = some .nonParentage ∨ w.suit = some .recognition) ∧ PresumptionOff w

/-- [법리] 혼인 외 출생자와 부 사이의 관계는 인지로만 생기므로, 인지 없이 존재확인을 구하는 소는 허용되지 않는다
(96므738, 2017므14817, 2018므11273). -/
def RecognitionOnly (w : World) : Prop :=
  w.suit = some .parentage ∧ w.outOfWedlockFather = true ∧ w.recognized = some false

/-- [법리 judgment_recognition] 재판으로 된 인지는 인지에 대한 이의의 소로 다툴 수 없다(80므109). -/
def JudgmentRecognition (w : World) : Prop :=
  w.suit = some .recogObjection ∧ w.recognizedByJudgment = some true

/-- 친생부인의 소를 낼 수 없는 사람이 냈다(제846조·제847조).
* 2005. 3. 31. 전에는 부만 낼 수 있었다.
* [법리 mother_only] 그 뒤의 `처`는 자의 생모에 한하고 재혼한 처는 들지 않는다(2013므4591). -/
def NoStanding (w : World) : Prop :=
  w.suit = some .denial ∧
  (w.plaintiff = some .laterWife ∨ w.plaintiff = some .child ∨ w.plaintiff = some .third ∨
    (w.plaintiff = some .motherWife ∧ ∃ f, w.filedBy = some f ∧ f < 20050331))

/-- [법리 both_dead] 제3자가 친생자관계존부확인을 구할 때의 피고를 잘못 정했다. 친자 가운데 산 사람이 있으면 그 사람,
모두 사망했으면 검사가 피고다(87므7, 2003므2503). -/
def WrongDefendant (w : World) : Prop :=
  (w.suit = some .nonParentage ∨ w.suit = some .parentage) ∧ w.plaintiff = some .third ∧
  ((w.parentAlive = some false ∧ w.childAlive = some false ∧
      (w.defendant = some .outsider ∨ w.defendant = some .livingParty)) ∨
   ((w.parentAlive = some true ∨ w.childAlive = some true) ∧
      (w.defendant = some .prosecutor ∨ w.defendant = some .outsider)))

/-- 제3자에게 친생자관계존부확인을 구할 이해관계가 없다.
[법리] 제777조의 친족이라는 사정만으로는 부족하다(2015므8351 전원합의체). -/
def NoInterest (w : World) : Prop :=
  (w.suit = some .nonParentage ∨ w.suit = some .parentage) ∧ w.plaintiff = some .third ∧ ¬ w.interested

/-! ## 2027-01에 더한 결론 -/

/-- [법리 consent_bars_denial] 제3자의 정자로 하는 인공수정에 동의한 남편이 나중에 이를 번복하고 친생부인의 소를 제기하는 것은 허용되지 않는다
(2016므2510 전원합의체). 동의가 있었는지는 법원이 인정한 사실이어야 하고, 동의가 밝혀지지 않은 경우와 친자관계를 공시·용인한
경우는 옮기지 않았다. -/
def ConsentBarsDenial (w : World) : Prop :=
  w.suit = some .denial ∧ w.plaintiff = some .husband ∧ w.conception = some .donorInMarriage ∧ w.donorConsent = some true

/-- 민법 시행 전의 입양을 동의가 없었다는 이유로 취소할 권리가 기간 경과로 소멸했다.
시행 전의 입양에 민법상 취소의 원인이 있으면 민법에 따라 취소할 수 있되 취소기간은 시행일부터 센다(민법 부칙 제18조 제1항).
제870조(부모 등의 동의)를 어긴 입양은 사유를 안 날부터 6월, 사유가 있는 날부터 1년이 지나면 취소를 청구하지 못한다
(제정 민법 제894조). 언제 알았는지와 상관없는 1년으로 셈하므로 6월보다 늦게 선다. 입양의 효력이 있는지는 말하지 않는다. -/
def OldAdoptionCancelLapsed (w : World) : Prop :=
  w.adoptConsentLacking = some true ∧
  ∃ a f, w.adoptedOn = some a ∧ a < 19600101 ∧ w.filedFrom = some f ∧ dayNum (limit 19600101 12) ≤ dayNum f

/-- [법리 prosecutor_defendant] 사실혼 당사자 한쪽이 사망했으면 제865조·제863조를 유추적용해 생존 당사자는 검사를 상대로 과거의 사실혼관계 존부확인을
구할 수 있다(94므1447, 81므76). 검사에게 피고적격이 있다는 것만 말한다. 확인의 이익과 기간은 말하지 않는다. -/
def ProsecutorProper (w : World) : Prop :=
  w.suit = some .deFactoMarriage ∧ w.defendant = some .prosecutor ∧ ∃ d, w.eventOn = some d

/-- [법리: false_report_adoption] 미성년자에 대한 거짓 인지신고가 입양으로서 효력이 없어, 양친자관계존부확인의 소에 걸리는 기간을 내세울 수 없다.
2013. 7. 1.부터 미성년자를 입양하려면 가정법원의 허가를 받아야 하고 이를 어긴 입양은 무효다(제867조 제1항, 제883조 제2호,
법률 제11300호). 거짓 신고가 입양신고의 효력을 가지려면 제883조 각 호의 무효사유가 없어야 한다(2009다4862. 출생신고에 관한
판결이다). 인지무효확인의 소에 다른 기간 제한이 있는지는 말하지 않는다. -/
def AdoptiveClockOff (w : World) : Prop :=
  w.suit = some .recogVoid ∧ w.childMinor = some true ∧ w.courtPermit = some false ∧
  ∃ d, w.recogReportedOn = some d ∧ 20130701 ≤ d

/-- [법리 denial_period_scope] 처가 낳지 않은 자를 처의 자로 신고한 호적을 두고 친자관계의 부존재확인을 구하는 소는 친생부인(적출자부인)의 소와
성질이 달라 그 제소기간의 제한을 받지 않는다(4291민상359. 의용민법 제825조 아래의 판결이다. 4293민공561은 처가 별거 중에
포태한 자에 관해 민법 제847조의 기간이 걸리지 않는다고 했을 뿐이어서 이 규칙의 근거로 세지 않는다). 사망을 안 날부터 세는 기간은 말하지 않는다. -/
def DenialPeriodOff (w : World) : Prop :=
  w.suit = some .nonParentage ∧ w.conception = some .notByWife

/-- 부(夫)가 낸 소가 친생부인의 소(제846조)가 아니라 제865조의 친생자관계부존재확인의 소이고, 제847조의 제소기간이 걸리지 않는다.
제846조는 제844조의 추정을 받는 자에 대해서만 친생부인의 소를 두고, 제847조 제1항의 기간은 그 소에만 있다. [법리 presumption_scope]
동거의 결여로 추정이 미치지 않으면 친자관계부존재확인의 소를 낼 수 있다(82므59, 88므85). 소의 상대방이 살아 있을 때만 세운다.
추정받지 않는다는 전제에서 낸 소일 것도 요구한다. -/
def DenialRulesOff (w : World) : Prop :=
  w.plaintiff = some .husband ∧ w.defendant = some .livingParty ∧ w.premiseUnpresumed = some true ∧ PresumptionOff w

/-! ## 혼인·입양의 취소 -/

/-- 취소사유가 있다. 중혼(제810조)은 전혼이 이어지고 있다는 사실에서 끌어낸다. [법리 bigamy_revived] 전혼을 해소한 이혼이 뒤에 취소되거나
무효로 확정되었으면([법리 bigamy_revived_consensual]은 협의이혼) 처음부터 이혼하지 않은 것이 되어 그 사이의 새 혼인은 중혼이다(84므9, 85므35, 86므125, 94므932). 나머지 사유는 판단을 받는다. -/
def GroundMet (w : World) : Prop :=
  (w.ground = some .bigamy ∧ (w.priorMarriageSubsisting = some true ∨ w.priorDivorceUndone = some true)) ∨ w.groundMet

/-- 취소사유가 있고 취소권이 기간 경과로 소멸하지 않았다. 권리남용과 취소청구권자는 말하지 않는다.
동의·허가 위반 입양은 제889조·제891조·제893조의 소멸 사유를 옮기지 않아 뺐다. -/
def Cancellable (w : World) : Prop :=
  (w.suit = some .marriageCancel ∨ (w.suit = some .adoptionCancel ∧
    (w.ground = some .adoptGrave ∨ w.ground = some .adoptFraud ∨ w.ground = some .adoptDuress))) ∧ GroundMet w ∧ Timely w

/-- 중혼을 한 사람이 사망한 뒤에도 전혼의 배우자가 살아 있는 상대방을 상대로 중혼의 취소를 구할 수 있다. [법리 bigamist_dead] 중혼으로 생긴
신분관계는 그 사망으로 소멸하지 않는다(91므535, 86므9). 권리남용은 말하지 않는다. -/
def CancellableAfterDeath (w : World) : Prop :=
  Cancellable w ∧ w.suit = some .marriageCancel ∧ w.ground = some .bigamy ∧ w.plaintiff = some .priorSpouse ∧
    w.defendant = some .livingParty ∧ ∃ d, w.bigamistDied = some d

/-- 근친혼의 취소권이 소멸했다(제820조). 2005. 3. 31. 전에는 혼인 중 자를 출생한 때, 그 뒤에는 혼인 중 포태한 때다.
옛 조문은 출생일이 2005. 3. 31. 전일 때만 적용한다. 그때 이미 소멸한 취소권은 개정으로 되살아나지 않는다(부칙 제2조).
법원이 어느 조문을 적용했는지는 묻지 않으므로, 출생일이 없으면 이 길로는 결론이 나오지 않는다. -/
def LostByPregnancy (w : World) : Prop :=
  w.suit = some .marriageCancel ∧ w.ground = some .kinship ∧
    ((w.bornInMarriage = some true ∧ ∃ b, w.childBorn = some b ∧ b < 20050331) ∨
     (w.pregnantInMarriage = some true ∧ ∃ f, w.filedFrom = some f ∧ 20050331 ≤ f))

/-! ## 규칙에 관한 일반 정리 -/

/-- 추정이 미친다는 것과 동거의 결여는 함께 서지 않는다. -/
theorem not_apart_of_notApart (w : World) (h : NotApart w) : ¬ Apart w := by
  rcases h with h | h | h <;> simp [Apart, h]

/-- 혈연이 없다는 사실을 바꾸어도 추정은 그대로다(2016므2510, 2021므13293). -/
theorem presumed_ignores_genetics (w : World) (b : Bool) :
    Presumed { w with geneticallyUnrelated := b } ↔ Presumed w := Iff.rfl

/-- 포태를 직접 인정한 사실에서 추정이 선다(제3자 정자 인공수정이 아닌 경우). -/
theorem presumed_of (w : World) (h : w.conception = some .inMarriage) (n : NotApart w) : Presumed w :=
  ⟨Or.inl (Or.inl h), n, fun hd => by rw [h] at hd; cases hd⟩

/-- 제3자 정자 인공수정이면 남편의 동의까지 있어야 추정이 선다. -/
theorem presumed_of_donor (w : World) (h : w.conception = some .donorInMarriage) (n : NotApart w)
    (c : w.donorConsent = some true) : Presumed w :=
  ⟨Or.inl (Or.inr h), n, fun _ => c⟩

/-- `NotLifted`가 서면 허가로 추정이 풀린 경우가 아니다. -/
theorem not_lifted_of (w : World) (h : NotLifted w) : ¬ LiftedByPermit w := by
  rintro ⟨hr, ⟨p, hp, _⟩, e, b, he, hb, h1, h2⟩
  rcases h with h | h | ⟨e', b', he', hb', h⟩
  · rw [hp] at h; cases h
  · rw [hr] at h; cases h
  · rw [he] at he'; rw [hb] at hb'; cases he'; cases hb'
    rcases h with h | h <;> omega

/-- 불허(`WrongAction`)와 허용(`OpenAction`)은 함께 서지 않는다. 처가 낳지 않았다거나 혼인 밖에서 포태했다고 적힌 사건은
추정의 요건과 어긋나므로 뺀다. -/
theorem wrongAction_not_open (w : World) (h1 : w.conception ≠ some .notByWife) (h2 : w.conception ≠ some .outOfWedlock)
    (h : WrongAction w) : ¬ OpenAction w := by
  obtain ⟨_, hp, hb, hl⟩ := h
  rintro ⟨_, h | h | h | h | h⟩
  · exact h1 h
  · exact h2 h
  · exact not_apart_of_notApart w hp.2.1 h
  · rw [hb] at h; cases h
  · exact not_lifted_of w hl h

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  suit := none
  plaintiff := none
  defendant := none
  ground := none
  filedFrom := none
  filedBy := none
  eventOn := none
  knownFrom := none
  knownBy := none
  birthKnownFrom := none
  birthKnownBy := none
  adultOn := none
  aliveOn := none
  capableOn := none
  repSued := none
  spouseDiedInTime := none
  endNotHoliday := false
  old847Applied := false
  marriedOn := none
  marriageEnded := none
  marriedAtBirth := false
  childBorn := none
  bornByWife := false
  conception := none
  donorConsent := none
  living := none
  geneticallyUnrelated := false
  broken := none
  permit := none
  registeredAsMarital := none
  parentAlive := none
  childAlive := none
  outOfWedlockFather := false
  recognized := none
  recognizedByJudgment := none
  pregnantInMarriage := none
  bornInMarriage := none
  priorMarriageSubsisting := none
  interested := False
  groundMet := False

/-- 아무 사실도 없으면 어느 결론도 나오지 않는다(침묵에서 결론이 나오지 않음). -/
theorem base_silent : ¬ Timely World.base ∧ ¬ Untimely World.base ∧ ¬ Presumed World.base ∧
    ¬ PresumptionOff World.base := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [Timely, Untimely, NoPeriod, OldDenialTimely, OldDenialUntimely, clockOf, Presumed, ConceivedInMarriage,
      BornInWindow, NotApart, PresumptionOff, Apart, LiftedByPermit, World.base]

/-! ## 날짜 경계의 확인 -/

/-- 2012. 2. 5. 사망을 알았으면 2014. 2. 5.까지 낼 수 있고 2. 6.부터 늦다. -/
example : limit 20120205 24 = 20140206 := by decide
/-- 윤년: 2010. 2. 28.에 알았으면 기산일이 3. 1.이라 2012. 2. 29.까지다. -/
example : limit 20100228 24 = 20120301 := by decide
/-- 2012. 2. 28.에 알았으면 기산일이 2. 29.이고 2014년에 해당일이 없어 2. 28.까지다. -/
example : limit 20120228 24 = 20140301 := by decide
/-- 11. 29.에 알았으면 3월의 해당일(2. 30.)이 없어 2월 말일까지다. -/
example : limit 20211129 3 = 20220301 := by decide
/-- 연말: 12. 31.에 안 사기는 3. 31.까지 취소를 청구한다. -/
example : limit 20211231 3 = 20220401 := by decide
/-- 부칙 제6조: 2004. 3. 30.에 알았으면 1년이 2005. 3. 30. 끝나 되살아나지 않고, 3. 31.에 알았으면 2006. 3. 31.까지다. -/
example : deathLimit 20040330 20050401 = 20050331 ∧ deathLimit 20040331 20050401 = 20060401 := by decide
/-- 개정법 시행 전에 낸 소는 1년이다. -/
example : deathLimit 20040301 20050330 = 20050302 := by decide
/-- 제847조: 불산입 기간 안에 알았으면 2007. 3. 30.까지다. -/
example : ground847Limit 20000101 = dayNum 20070331 := by decide
/-- 제847조: 시행일 전날에 안 사람의 기산일은 시행일이다. -/
example : ground847Limit 20050330 = dayNum 20070331 ∧ ground847Limit 20050331 = dayNum 20070401 := by decide
/-- 부칙 제3조 제1항: 1997. 3. 27. 전에 2년이 거의 찼으면 시행일부터 30일(2005. 4. 29.)까지다. -/
example : ground847Limit 19950401 = dayNum 20050430 := by decide
/-- 1997. 3. 27. 전에 2년이 이미 찼으면 되살아나지 않는다. -/
example : ground847Limit 19950326 = dayNum 19970327 := by decide
/-- 200일·300일의 경계(혼인 2010. 1. 1.: 200일째 7. 20., 종료 2010. 1. 1.: 300일째 10. 28.). -/
example : dayNum 20100101 + 200 = dayNum 20100720 ∧ dayNum 20100101 + 300 = dayNum 20101028 := by decide

/-! ## 반례 시험 -/

/-- 사망을 안 날부터 2년이 하루 지났어도 말일이 공휴일일 수 있으면 늦었다고 단정하지 않는다. -/
example : ¬ Untimely { World.base with
    suit := some .recognition, defendant := some .prosecutor, plaintiff := some .child,
    knownBy := some 20120205, adultOn := some 20000101, filedFrom := some 20140206, filedBy := some 20140206 } := by
  rintro (h | ⟨c, d, f, L, hc, ⟨u, hu, hd⟩, hf, hL, h⟩ | ⟨e, f, hc, _⟩)
  · simp [OldDenialUntimely, World.base] at h
  · simp [clockOf, World.base] at hc hu hf hd
    subst hc; subst hu; subst hf
    rcases hd with hd | hd <;> subst hd <;> simp [limitDay] at hL <;> subst hL <;> revert h <;> decide
  · simp [clockOf, World.base] at hc

/-- 91므566의 모습: 혼인 중 동거하며 포태했으나 확정된 부존재확인 심판이 있다. 추정의 요건(`Presumed`)과 허용(`OpenAction`)이
함께 서므로 `Presumed`는 불허의 목표가 될 수 없다. 고치기 전에는 `Presumed`만으로 불허라고 했다. -/
example : let w := { World.base with
    suit := some .recognition, conception := some .inMarriage, living := some .together, broken := some true }
    Presumed w ∧ OpenAction w ∧ ¬ WrongAction w := by
  simp [Presumed, ConceivedInMarriage, NotApart, DonorConsented, OpenAction, PresumptionOff, WrongAction]

/-- 혼인 종료 뒤 300일 안에 태어난 자에 대해 인지 허가와 신고가 있었다. 추정의 요건은 갖추었으나 불허가 아니다. -/
example : let w := { World.base with
    suit := some .recognition, conception := some .inMarriage, living := some .noneShown, broken := some false,
    marriageEnded := some 20190101, childBorn := some 20190601, permit := some (some 20190901),
    registeredAsMarital := some false }
    Presumed w ∧ OpenAction w ∧ ¬ WrongAction w := by
  have hl : LiftedByPermit { World.base with
      suit := some .recognition, conception := some .inMarriage, living := some .noneShown, broken := some false,
      marriageEnded := some 20190101, childBorn := some 20190601, permit := some (some 20190901),
      registeredAsMarital := some false } :=
    ⟨rfl, ⟨20190901, rfl, by decide⟩, 20190101, 20190601, rfl, rfl, by decide, by decide⟩
  exact ⟨presumed_of _ rfl (Or.inr (Or.inr rfl)), ⟨Or.inr rfl, Or.inr (Or.inr (Or.inr (Or.inr hl)))⟩,
    fun h => not_lifted_of _ h.2.2.2 hl⟩

/-- 추정을 깨뜨린 재판이나 허가에 관해 적힌 것이 없으면 불허라고 단정하지 않는다. -/
example : ¬ WrongAction { World.base with
    suit := some .nonParentage, conception := some .inMarriage, living := some .together } ∧
    ¬ WrongAction { World.base with
    suit := some .nonParentage, conception := some .inMarriage, living := some .together, broken := some false } := by
  simp [WrongAction, NotLifted, World.base]

/-- 남편이 동의하지 않은 제3자 정자 인공수정이면 동거했어도 추정된다고 하지 않는다. 혼인 중 출생의 날짜만 넣어도 같다.
추정이 배제된다고도 하지 않는다. 고치기 전에는 동의를 묻지 않아 추정이 섰다. -/
example : let w := { World.base with
    conception := some .donorInMarriage, donorConsent := some false, living := some .together,
    bornByWife := true, marriedOn := some 19850802, childBorn := some 19930320, marriedAtBirth := true }
    ConceivedInMarriage w ∧ ¬ Presumed w ∧ ¬ PresumptionOff w := by
  simp [Presumed, ConceivedInMarriage, DonorConsented, PresumptionOff, Apart, LiftedByPermit, World.base]

/-- 동의했는지 적히지 않았으면 추정된다고 하지 않고, 동의했으면 추정된다. -/
example : ¬ Presumed { World.base with conception := some .donorInMarriage, living := some .together } ∧
    Presumed { World.base with
      conception := some .donorInMarriage, donorConsent := some true, living := some .together } := by
  simp [Presumed, ConceivedInMarriage, DonorConsented, NotApart, World.base]

/-- 혼인 전에 포태한 자를 2010년에 출생했다. 출생이 개정 뒤라 옛 제820조로 소멸하지 않는다. 고치기 전에는 날짜를 보지 않고
법원이 옛 조문을 적용했다는 표시만으로 소멸이 섰다. -/
example : ¬ LostByPregnancy { World.base with
    suit := some .marriageCancel, ground := some .kinship, bornInMarriage := some true, pregnantInMarriage := some false,
    childBorn := some 20100601, filedFrom := some 20110101, filedBy := some 20110101 } := by
  simp [LostByPregnancy]

/-- 출생일이 적히지 않으면 옛 조문으로 소멸했다고 하지 않고, 2005. 3. 30. 출생이면 소멸한다. -/
example : ¬ LostByPregnancy { World.base with
    suit := some .marriageCancel, ground := some .kinship, bornInMarriage := some true } ∧
    LostByPregnancy { World.base with
    suit := some .marriageCancel, ground := some .kinship, bornInMarriage := some true, childBorn := some 20050330 } := by
  simp [LostByPregnancy, World.base]

/-- 살아 있는 부를 상대로 한 인지청구에는 기간 경과가 서지 않는다. -/
theorem not_untimely_living (w : World) (hs : w.suit = some .recognition) (hd : w.defendant = some .livingParty) : ¬ Untimely w := by
  rintro (h | ⟨c, d, f, L, hc, _⟩ | ⟨e, f, hc, _⟩)
  · simp [OldDenialUntimely, hs] at h
  · simp [clockOf, hs, hd] at hc
  · simp [clockOf, hs, hd] at hc

/-! ### 2027-01에 더한 규칙의 반례 -/

/-- 동의가 적히지 않았거나 원고가 처이면 동의를 이유로 막지 않는다. -/
example : ¬ ConsentBarsDenial { World.base with
    suit := some .denial, plaintiff := some .husband, conception := some .donorInMarriage } := by
  simp [ConsentBarsDenial, World.base]
example : ¬ ConsentBarsDenial { World.base with
    suit := some .denial, plaintiff := some .motherWife, conception := some .donorInMarriage, donorConsent := some true } := by
  simp [ConsentBarsDenial]
/-- 시행일부터 1년이 되는 1961. 1. 1.까지는 소멸하지 않고 그 다음 날부터 소멸한다. -/
def oldAdoption (f : Date) : World :=
  { World.base with adoptedOn := some 19540729, adoptConsentLacking := some true, filedFrom := some f }
example : ¬ OldAdoptionCancelLapsed (oldAdoption 19610101) := by
  rintro ⟨_, a, f, _, _, hf, hd⟩
  simp [oldAdoption] at hf; subst hf; exact absurd hd (by decide)
example : OldAdoptionCancelLapsed (oldAdoption 19610102) := ⟨rfl, _, _, rfl, by decide, rfl, by decide⟩
/-- 허가제가 시행되기 전의 신고이거나 허가를 받았으면 서지 않는다. -/
example : ¬ AdoptiveClockOff { World.base with
    suit := some .recogVoid, childMinor := some true, courtPermit := some false, recogReportedOn := some 20130630 } := by
  simp [AdoptiveClockOff]
example : ¬ AdoptiveClockOff { World.base with
    suit := some .recogVoid, childMinor := some true, courtPermit := some true, recogReportedOn := some 20141224 } := by
  simp [AdoptiveClockOff]
/-- 추정이 미치는 자이면 추정받지 않는다는 전제로 소를 냈어도 제847조의 기간을 면하지 못한다. -/
example : ¬ DenialRulesOff { World.base with
    plaintiff := some .husband, defendant := some .livingParty, premiseUnpresumed := some true, conception := some .inMarriage,
    living := some .apartMeeting } := by
  simp [DenialRulesOff, PresumptionOff, Apart, LiftedByPermit, World.base]
/-- 전혼이 유효하게 해소되었으면(이혼이 취소되지 않았으면) 중혼이 아니다. 중혼을 한 사람의 사망이 적히지 않으면 사망 뒤의 결론도 서지 않는다. -/
example : ¬ GroundMet { World.base with ground := some .bigamy, priorDivorceUndone := some false } := by
  simp [GroundMet, World.base]
example : ¬ CancellableAfterDeath { World.base with
    suit := some .marriageCancel, ground := some .bigamy, priorMarriageSubsisting := some true, plaintiff := some .priorSpouse,
    defendant := some .livingParty } := by
  simp [CancellableAfterDeath, World.base]
/-- 상대방이 살아 있으면(사망이 적히지 않으면) 검사가 피고가 되지 않는다. 처가 낳은 자면 기간의 면제가 서지 않는다. -/
example : ¬ ProsecutorProper { World.base with suit := some .deFactoMarriage, defendant := some .prosecutor } := by
  simp [ProsecutorProper, World.base]
example : ¬ DenialPeriodOff { World.base with suit := some .nonParentage, conception := some .inMarriage } := by
  simp [DenialPeriodOff]

end VJK.Civil.Parentage
