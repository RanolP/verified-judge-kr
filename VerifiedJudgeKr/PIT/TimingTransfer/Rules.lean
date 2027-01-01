import VerifiedJudgeKr.Basic

/-!
# 소득세 수입시기·귀속연도 (소득세법 제39조·제98조, 시행령 제45~51조·제162조): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/pit39/rules.json`. 조문 번호는 현행 기준이며 옛 조문의 문언은
대조하지 못한 것이 있다(`rules_notes.md`). 구조는 cit40과 같고, 과세기간은 1. 1.~12. 31.이므로
(소득세법 제5조) 연도 하나로 적는다. 단서·예외의 부존재는 요구하지 않는다. 사람 검토 전이다.
-/

namespace VJK.PIT.TimingTransfer

/-- 소득·수입의 종류(사실). -/
inductive Item
  /-- 양도소득의 자산 양도. -/
  | capital
  /-- 사업소득의 상품·제품 판매. -/
  | goods
  /-- 사업소득의 자산(부동산 등) 매매. -/
  | bizAsset
  /-- 부동산 임대료. -/
  | rent
  /-- 비영업대금의 이익. -/
  | loanInterest
  /-- 어음의 할인. -/
  | discount
  /-- 건설·용역의 제공(사업소득). -/
  | service
  /-- 인적용역. -/
  | personal
  /-- 법인의 소득처분에 의한 상여(인정상여). -/
  | deemedBonus
  /-- 의제배당. -/
  | deemedDividend
  /-- 주식매수선택권. -/
  | stockOption
  /-- 계약금이 위약금으로 대체되는 기타소득. -/
  | penalty
  /-- 그 밖의 채권·권리. -/
  | claim
  /-- 임대차 쟁송(미지급임대료 청구 쟁송은 제외)의 판결·화해로 받는, 지난 기간의 임대료상당액.
  미지급임대료 청구 쟁송이나 변제 공탁금은 `rent`로 적는다. -/
  | rentAward
  | other
  deriving Repr, DecidableEq

structure World where
  /-- 문제된 과세기간(연도). -/
  year : Option Nat
  /-- 처분이 "이 소득은 이 과세기간에 속한다(과세할 수 있다)"를 전제하면 `true`, 반대면 `false`. -/
  disp : Bool
  item : Item
  delivered : Option Date
  paid : Option Date
  registered : Option Date
  used : Option Date
  dueDate : Option Date
  received : Option Date
  completed : Option Date
  /-- 어음 만기일. -/
  noteDue : Option Date
  /-- 상여처분의 대상 근로를 제공한 날(해당 사업연도 중). -/
  worked : Option Date
  /-- 주식 소각·감자 등 결정일. -/
  resolved : Option Date
  /-- 선택권 행사일. -/
  exercised : Option Date
  /-- 계약의 위약·해약이 확정된 날. -/
  breach : Option Date
  /-- 계약금이 위약금·배상금으로 대체되는 경우다(시행령 제50조①1의2호). -/
  depositForfeited : Bool
  claimDate : Option Date
  /-- 채권에 관한 소송의 판결이 확정된 날. -/
  litigationFinal : Option Date
  /-- 채권에 관한 소송에서 민사조정이 성립한 날. -/
  settledOn : Option Date
  -- 2027-01 규칙 추가(사실 필드)
  /-- 받은 이자가, 앞선 과세기간의 총수입금액 계산에서 시행령 제51조⑦에 따라 회수금을 원금에 먼저 충당하여 빼 두었던 이자다
  (그렇게 계산되었다는 사실이다. 채권이 회수불능이라는 평가는 말하지 않는다). -/
  interestSetAside : Bool
  /-- 이자를 가집행선고부 판결에 따른 강제집행의 배당으로 받았다. -/
  byProvisionalExec : Bool
  /-- 빌려준 원금. -/
  principal : Option Won
  /-- 회수 당시까지 생긴 이자채권의 금액. -/
  interestClaim : Option Won
  /-- 배당·변제로 회수한 금액(비용의 몫을 빼지 않은 금액). -/
  recovered : Option Won
  -- 평가적 원시 술어
  /-- `d`가 청산·등기·사용수익 가운데 가장 먼저다. -/
  firstEvent : Date → Prop
  /-- 채권에 관한 분쟁이 채무자의 명백히 부당한 다툼이 아니다. -/
  disputeReasonable : Prop
  legalBar : Prop
  /-- 채권(대금)의 회수불능이 객관적으로 명백하게 되어 소득의 실현가능성이 전혀 없게 되었다. -/
  uncollectible : Prop
  /-- 원리금 채권의 일부만 회수되었고, 회수 당시를 기준으로 나머지 채권의 회수불능이 객관적으로 명백하다. -/
  restUncollectible : Prop

def World.base : World where
  year := none
  disp := true
  item := .other
  delivered := none
  paid := none
  registered := none
  used := none
  dueDate := none
  received := none
  completed := none
  noteDue := none
  worked := none
  resolved := none
  exercised := none
  breach := none
  depositForfeited := false
  claimDate := none
  litigationFinal := none
  settledOn := none
  interestSetAside := false
  byProvisionalExec := false
  principal := none
  interestClaim := none
  recovered := none
  firstEvent := fun _ => True
  disputeReasonable := True
  legalBar := False
  uncollectible := True
  restUncollectible := True

def InYear (w : World) (d : Date) : Prop := w.year = some (Date.year d)

def OutYear (w : World) (d : Date) : Prop := ∃ y, w.year = some y ∧ Date.year d ≠ y

/-- [법리 disputedClaim] 채권의 존부·범위를 둘러싼 명백히 부당하지 않은 분쟁이 소송으로 가서 판결이 확정되었다(조정이 성립했다).
이때 그 전의 날에는 권리가 확정되었다고 할 수 없다(96누2200, 91누8180, 87누407). -/
def Disputed (w : World) : Prop := 
  ((∃ d, w.litigationFinal = some d) ∨ ∃ d, w.settledOn = some d) ∧ w.disputeReasonable

/-- 조문·법리가 정하는 수입시기. 분쟁 채권 법리(`Disputed`)가 조문상 날짜를 배제하는 것은 판례로 확인한
인적용역과 그 밖의 채권 갈래에만 두었다(`rules_notes.md`). -/
inductive Ref (w : World) : Date → Prop
  /-- 법 제98조, 시행령 제162조①: 양도시기는 대금 청산일. -/
  | capitalPaid (d) (hi : w.item = .capital) (h : w.paid = some d) : Ref w d
  /-- 시행령 제162조①2호: 청산 전에 소유권이전등기를 하면 등기접수일. -/
  | capitalReg (d p) (hi : w.item = .capital) (h : w.registered = some d) (hp : w.paid = some p) (hlt : d < p) :
      Ref w d
  | capitalFirst (d) (hi : w.item = .capital) (h : w.registered = some d) (hf : w.firstEvent d) : Ref w d
  /-- 시행령 제48조 1호: 상품 등은 인도한 날. -/
  | goods (d) (hi : w.item = .goods) (h : w.delivered = some d) : Ref w d
  /-- 시행령 제48조 11호: 자산 매매는 청산일, 청산 전 등기·사용수익하면 그 날. -/
  | bizPaid (d) (hi : w.item = .bizAsset) (h : w.paid = some d) : Ref w d
  | bizFirst (d) (hi : w.item = .bizAsset) (h : w.registered = some d) (hf : w.firstEvent d) : Ref w d
  /-- 구 시행령 제57조④10호(1995년까지): 청산 전 인도일. -/
  | bizDelivered (d) (hi : w.item = .bizAsset) (h : w.delivered = some d) (hf : w.firstEvent d)
      (hv : d < 19960101) : Ref w d
  /-- 대통령령 제14467호(1996)부터: 청산 전 사용수익일. -/
  | bizUsed (d) (hi : w.item = .bizAsset) (h : w.used = some d) (hf : w.firstEvent d) (hv : 19960101 ≤ d) :
      Ref w d
  /-- 지급일이 정해진 임대료는 그 날: 부동산임대는 구 시행령 제57조③1호(1994년까지), 제47조 1호(2009년까지),
  현행 시행령 제48조 10호의4. -/
  | rent (d) (hi : w.item = .rent) (h : w.dueDate = some d) : Ref w d
  /-- 시행령 제48조 10호의4 나: 지급일이 정해지지 않은 임대료는 지급을 받은 날. -/
  | rentReceived (d) (hi : w.item = .rent) (hq : w.dueDate = none) (h : w.received = some d) : Ref w d
  /-- 시행령 제45조 9의2호(대통령령 제15191호, 1997 신설): 비영업대금 이익은 약정 이자지급일.
  1996년까지의 조문 근거는 확인하지 못해 가정으로 본다. -/
  | interestDue (d) (hi : w.item = .loanInterest) (h : w.dueDate = some d) : Ref w d
  /-- 같은 호 단서: 약정이 없거나 약정일 전에 받으면 지급일. 여기서는 받은 날이 약정일 전인 경우. -/
  | interestEarly (d q) (hi : w.item = .loanInterest) (h : w.received = some d) (hq : w.dueDate = some q)
      (hlt : d < q) : Ref w d
  /-- 시행령 제45조 9의2호 단서: 이자지급일의 약정이 없으면(`dueDate = none`) 이자지급일. -/
  | interestNoDue (d) (hi : w.item = .loanInterest) (hq : w.dueDate = none) (h : w.received = some d) : Ref w d
  /-- 시행령 제45조 9의2호 단서의 뒷부분: 제51조⑦에 따라 총수입금액에서 뺐던 이자를 지급받는 경우에는 그 지급일.
  [법리 provisionalDividend] 가집행선고부 판결에 따라 배당받은 것도 그날 지급받은 것이다. 뒤에 판결이 취소되어 반환할 수 있어도
  같다(2008두20871의 원심 a56이 말한 법리를 대법원이 s13에서 받아들였다. 지연손해금에 관하여 2015다35270). 제51조⑦은 1999년 과세기간부터 있다. 다투어지지 않는 보통의 변제는 여기에 옮기지 않았다. -/
  | provisionalDividend (d) (hi : w.item = .loanInterest) (hs : w.interestSetAside = true)
      (hx : w.byProvisionalExec = true) (h : w.received = some d) (hv : 19990101 ≤ d) : Ref w d
  /-- 시행령 제48조 10호: 어음 만기일. -/
  | discount (d) (hi : w.item = .discount) (h : w.noteDue = some d) : Ref w d
  /-- 시행령 제48조 5호: 용역 완료일·인도일. -/
  | service (d) (hi : w.item = .service) (h : w.completed = some d) : Ref w d
  -- 인적용역은 문언이 세 번 바뀌었다. 과세기간 대신 기준일 `d`로 판을 고른다(`rules_notes.md`).
  /-- 구 시행령 제57조④7호, 구 시행령 제48조 8호(1998년까지): 약정에 의한 대가 지급일.
  약정이 없을 때의 완료일은 `personalDone`이며 약정의 부존재는 요구하지 않는다. -/
  | personalAgreed (d) (hi : w.item = .personal) (h : w.dueDate = some d) (hv : d < 19990101)
      (hn : ¬ Disputed w) : Ref w d
  /-- 시행령 제48조 8호(대통령령 제17825호, 2003부터): 지급받기로 한 날과 완료일 중 빠른 날이 지급일. -/
  | personalDue (d c) (hi : w.item = .personal) (h : w.dueDate = some d) (hc : w.completed = some c)
      (hle : d ≤ c) (hv : 20030101 ≤ d) (hn : ¬ Disputed w) : Ref w d
  /-- 완료일. 2002년까지는 그대로, 2003년부터는 지급받기로 한 날보다 이르다는 판단이 필요하다. -/
  | personalDone (d) (hi : w.item = .personal) (h : w.completed = some d)
      (hf : d < 20030101 ∨ w.firstEvent d) (hn : ¬ Disputed w) : Ref w d
  /-- 시행령 제49조①3호: 인정상여는 해당 사업연도 중 근로를 제공한 날. -/
  | deemedBonus (d) (hi : w.item = .deemedBonus) (h : w.worked = some d) : Ref w d
  /-- 시행령 제46조 4호: 의제배당은 주식 소각 등 결정일. -/
  | deemedDividend (d) (hi : w.item = .deemedDividend) (h : w.resolved = some d) : Ref w d
  /-- [법리 optionExercise] 주식매수선택권은 행사한 때 소득이 확정. -/
  | stockOption (d) (hi : w.item = .stockOption) (h : w.exercised = some d) : Ref w d
  /-- 시행령 제50조①1의2호(대통령령 제23588호, 2012. 2. 2. 신설, 시행일이 속하는 과세기간에 발생하는 소득분부터):
  계약금이 위약금·배상금으로 대체되는 경우에만 위약·해약이 확정된 날. 그 밖의 위약금(제3호)과 그 전의 판(구 제57조⑨,
  제50조①)은 지급받은 날이며 그 갈래는 규칙에 없다(`rules_notes.md`). -/
  | penalty (d) (hi : w.item = .penalty) (hf : w.depositForfeited = true) (h : w.breach = some d)
      (hv : 20120101 ≤ d) : Ref w d
  /-- 법 제39조① 권리확정주의, [법리 exercisable]. -/
  | claim (d) (hi : w.item = .claim) (h : w.claimDate = some d) (hb : ¬ w.legalBar) (hn : ¬ Disputed w) : Ref w d
  /-- [법리 disputedClaim] 소득의 지급자와 수급자 사이에 채권의 존부·범위에 관한 분쟁이 소송으로 갔고 그 분쟁이 명백히 부당하다고 할 수 없으면,
  판결이 확정된 때(96누2200, 96누19154, 87누407). -/
  | disputed (d) (h : w.litigationFinal = some d) (hr : w.disputeReasonable) : Ref w d
  /-- 그 소송이 민사조정으로 끝났으면 조정이 성립한 때. 조정은 재판상의 화해와 효력이 같고(민사조정법 제29조), 화해조서는 확정판결과 효력이
  같으므로(민사소송법 제220조) 판결이 확정된 때로 본다([법리 disputedClaim], 2017두56575 s24가 그렇게 적용했다). -/
  | disputeSettled (d) (h : w.settledOn = some d) (hr : w.disputeReasonable) : Ref w d

  /-- 임대료상당액은 판결·화해가 있은 날(`litigationFinal`). 구 시행령 제47조 제3호(2009년까지), 시행령 제48조
  제10호의4 다목(2010년부터). 영 제14860호 판에서 확인했고 부칙 제2조에 따라 1996년 과세기간부터 둔다. -/
  | rentAward (d) (hi : w.item = .rentAward) (h : w.litigationFinal = some d) (hv : 19960101 ≤ d) : Ref w d

def Attributed (w : World) : Prop := ∃ d, Ref w d ∧ InYear w d

/-- 기준일이 다른 과세기간이거나, [법리 uncollectible](비영업대금은 시행령 제51조⑦)에 따라 과세할 수 없다. -/
def NotAttributed (w : World) : Prop := (∃ d, Ref w d ∧ OutYear w d) ∨ w.uncollectible

/-- [법리 principalFirst] 원리금 채권의 일부만 회수되고 나머지의 회수불능이 객관적으로 명백하면, 민법의 변제충당과 관계없이 회수금에서
원금을 먼저 빼고 남는 금액 `n`의 한도에서만 이자소득이 있다(97누10369 s8. 원금에 못 미치면 이자소득이 없다는 부분은 91누3420도 같다).
비용의 몫은 빼지 않으므로 `n`은 상한이다. -/
def RealizedInterest (w : World) (n : Won) : Prop :=
  w.item = .loanInterest ∧ w.restUncollectible ∧ ∃ p r, w.principal = some p ∧ w.recovered = some r ∧ n = max 0 (r - p)

/-- 이자소득으로 실현된 금액이 이자채권의 금액보다 적다: 회수금을 이자에 먼저 충당해 이자채권 전부를 이자소득으로 과세할 수 없다. -/
def InterestReduced (w : World) : Prop :=
  ∃ n i, RealizedInterest w n ∧ w.interestClaim = some i ∧ n < i

def Upheld (w : World) : Prop := (w.disp = true ∧ Attributed w) ∨ (w.disp = false ∧ NotAttributed w)

def Struck (w : World) : Prop := (w.disp = true ∧ NotAttributed w) ∨ (w.disp = false ∧ Attributed w)

end VJK.PIT.TimingTransfer
