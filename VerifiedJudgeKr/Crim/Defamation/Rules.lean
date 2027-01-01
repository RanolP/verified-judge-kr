import VerifiedJudgeKr.Basic

/-!
# 명예훼손·모욕 (형법 제20조, 제307조~제311조, 정보통신망법 제61조·제70조, 군형법 제64조 제2항)

조문 원문은 싣지 않고 위치만 참조한다. 구성요건 문언은 형법 제정 뒤 그대로이고(법률 제5057호 등은 법정형만 바꿈),
정보통신망 이용 명예훼손은 법률 제6360호 제61조(2001. 7. 1. 시행)가 뒤에 제70조가 되었다. 설계 이유와
판단 전제를 받는 기준은 `docs/defamation/rules_notes.md`에 있다.

* 값 필드(`reach`, `medium`, `victim`, `toldTo`)는 원자 사실이다. 법원이 말하지 않으면 `none`이다.
* `Prop` 필드는 원자 사실로 풀지 못한 평가적 판단이다. 판결에서 받으면 "법원의 판단을 전제로 받음"이다.
* 유죄 목표는 조문의 요건을 모두 요구한다. 무죄 목표는 그 죄의 부정이다.
-/

namespace VJK.Crim.DefamationLedger

/-- 표현이 직접 닿은 범위. -/
inductive Reach
  /-- 불특정 또는 다수에게 직접(공개 게시판, 다수 앞 발언, 배포, 방송). -/
  | public
  /-- 특정한 한 사람 또는 소수. -/
  | few
  /-- 귀엣말 등 그 말의 대상인 본인만 들을 수 있는 방법. -/
  | subjectOnly
  deriving DecidableEq, Repr

/-- 표현 수단. -/
inductive Medium
  | newspaper
  | magazine
  | radio
  /-- 그 밖의 인쇄물·문서(유인물, 팩스, 편지, 책자 등). -/
  | printed
  /-- 정보통신망(인터넷 게시, 전자우편, 메신저). -/
  | internet
  /-- 말, 확성기, 현수막, 텔레비전 등 위에 들지 않는 수단. -/
  | other
  deriving DecidableEq, Repr

inductive Victim
  | person
  /-- 국가 또는 지방자치단체. -/
  | stateOrLocal
  /-- 사망한 사람(제308조의 객체). -/
  | deceased
  deriving DecidableEq, Repr

/-- 기사 재료를 직접 건넨 상대방(제보형 출판물 명예훼손). -/
inductive Recipient
  | journalist
  | nonJournalist
  deriving DecidableEq, Repr

/-- 말이나 행동을 밖으로 낸 방식(군형법 제64조 제2항 "문서, 도화 또는 우상을 공시하거나 연설 또는 그 밖의 공연한 방법"). -/
inductive Delivery
  /-- 문서·도화·우상의 공시(공개적으로 게시하여 일반에게 널리 알림, 2022도5937 s41). -/
  | posted
  /-- 연설(여러 사람 앞에서 자기의 주의·주장·의견을 진술함, 2022도5937 s41). -/
  | speech
  /-- 불특정 또는 다수인에게 공개적으로 자기의 주의·주장·의견을 알리는 그 밖의 수단이나 방식. -/
  | otherOpen
  /-- 상대방을 향해 내뱉은 말이나 행동을 곁에 있던 사람이 우연히 듣거나 보았을 뿐이다. -/
  | overheard
  deriving DecidableEq, Repr

structure World where
  /-- 행위일. -/
  actDate : Nat
  reach : Option Reach
  medium : Option Medium
  victim : Option Victim
  toldTo : Option Recipient
  /-- 말을 들은 기자가 기사화하여 보도하지 않았다(원자 사실). -/
  notReported : Prop
  /-- 떠도는 불미스러운 소문의 진위를 확인하려고 남에게 물었다(원자 사실). -/
  askedToVerify : Prop := False
  /-- 문제의 말은 자기가 그 질문을 하는 과정에서 나왔다(원자 사실). -/
  saidWhileAsking : Prop := False
  /-- 자기가 그런 말을 하였는지, 그 말이 정말인지 확인을 요구받았다(원자 사실). -/
  askedIfTrue : Prop := False
  /-- 문제의 말은 그 확인요구에 답하려고, 대답하는 과정에서 나왔다(원자 사실). -/
  saidInAnswer : Prop := False
  /-- 피해자가 행위자의 상관이다(군형법 제2조 제1호의 상관, 원자 사실). -/
  victimSuperior : Prop := False
  /-- 말이나 행동을 밖으로 낸 방식(원자 사실). -/
  delivery : Option Delivery := none
  -- 이하 평가적 원시 술어
  spreadLikely : Prop      -- 전파가능성(객관)
  reportExpected : Prop    -- 기사화를 특별히 부탁하였거나 기사화가 고도로 예상되는 특별한 사정
  factStated : Prop        -- 증명 가능한 구체적 사실의 적시(의견·가치판단이 아님)
  identified : Prop        -- 피해자 특정
  defames : Prop           -- 사회적 평가를 저하시킬 만한 내용
  intent : Prop            -- 고의(훼손·모욕의 인식. 전파가능성에 기댈 때는 그 위험의 인식·용인을 포함)
  falsityProven : Prop     -- 적시 사실이 허위라는 점의 증명
  mainPartTrue : Prop      -- 중요한 부분이 객관적 사실과 합치
  knewFalse : Prop         -- 허위라는 인식
  beliefReason : Prop      -- 진실이라고 믿을 상당한 이유
  publicInterest : Prop    -- 주요한 목적·동기가 공공의 이익(부수적 사익이 있어도 된다)
  slanderPurpose : Prop    -- 사람을 비방할 목적
  specialMalice : Prop     -- 공익에 관한 것인데도 비방 목적을 인정할 특별한 사정
  circulable : Prop        -- 등록·출판된 제본인쇄물에 준하는 유통성·통용성
  insulting : Prop         -- 사회적 평가를 저하시킬 만한 추상적 판단·경멸적 감정의 표현
  socialNormOk : Prop      -- 사회상규에 위배되지 않는 행위(형법 제20조)
  talkWithIntent : Prop := False -- 소문을 확인하거나 질문에 대답하다 나온 말인데도 내용·경위·동기·상황에 비추어 훼손의 고의를 인정할 사정
  comparableMethod : Prop := False -- 그 밖의 방식이 공시·연설에 상응하는 정도인지(군형법 제64조 제2항)

def World.base : World :=
  { actDate := 20100101, reach := none, medium := none, victim := none, toldTo := none, notReported := False,
    spreadLikely := False, reportExpected := False, factStated := False, identified := False,
    defames := False, intent := False, falsityProven := False, mainPartTrue := False,
    knewFalse := False, beliefReason := False, publicInterest := False, slanderPurpose := False,
    specialMalice := False, circulable := False, insulting := False, socialNormOk := False }

/-- [법리 journalist_unpublished] 기자를 통해 사실을 적시하는 경우 기사화되어 보도되어야 공표되므로, 취재만 하고 보도하지 않았으면 전파가능성이 없다
(99도5622). -/
def UnpublishedInterview (w : World) : Prop := w.toldTo = some .journalist ∧ w.notReported

/-- 공연성(제307조·제311조 "공연히", 정보통신망법 제70조 "공공연하게").
[법리 publicity_spread] 불특정 또는 다수인이 인식할 수 있는 상태. 특정 소수에게 했어도 전파가능성이 있으면 되고, 없으면 공연성이 없다
(83도891, 99도4579, 2016도21547). 2020도5813 전원합의체가 유지했다.
[법리 whisper_self] 본인만 들을 수 있게 그 사람에 관한 말을 했으면 전파가능성이 있다고 볼 수 없다(2004도2880). -/
def Public (w : World) : Prop :=
  w.reach = some .public ∨ (w.spreadLikely ∧ w.reach ≠ some .subjectOnly ∧ ¬ UnpublishedInterview w)

/-- [법리 gov_not_victim] 국가나 지방자치단체는 명예훼손죄·모욕죄의 피해자가 될 수 없다(2014도15290). -/
def Eligible (w : World) : Prop := w.victim ≠ some .stateOrLocal

/-- 허위의 사실(제307조 제2항). [법리] 중요한 부분이 객관적 사실과 합치하면 허위가 아니고, 허위의 증명책임은 검사에게 있다. -/
def False_ (w : World) : Prop := w.falsityProven ∧ ¬ w.mainPartTrue

/-- 위법성 조각(제310조). "진실한 사실로서 오로지 공공의 이익에 관한 때".
[법리] 진실의 증명이 없어도 진실이라고 믿을 상당한 이유가 있으면 된다. -/
def Justified (w : World) : Prop := w.publicInterest ∧ (w.mainPartTrue ∨ w.beliefReason)

/-- [법리 rumor_check, answer_to_question] 소문의 진위를 확인하려고 질문하는 과정에서 한 말(2018도4200 s7. 85도588은 소문 자체를 물은 사안)과, 그런 말을 한 것이 정말이냐는
질문에 대답하는 과정에서 하게 된 말(83도1017; 2008도6515 s36, 2010도2877 s12가 인용)에는 그 동기에 비추어
명예훼손의 고의를 인정할 수 없다. 묻거나 대답했다는 것만으로는 모자라고, 문제의 말이 그 과정에서 나왔어야 한다.
뒤의 2021도17744 s12는 "인정하기 어려울 수 있고"라고 약하게 적어 고의를 인정할 여지를 남겼고 2018도4200도 "어렵다"고 한다. 그래서
그런데도 고의를 인정할 사정(`talkWithIntent`)이 있으면 이 법리를 쓰지 않는다. -/
def QuestionTalk (w : World) : Prop :=
  ((w.askedToVerify ∧ w.saidWhileAsking) ∨ (w.askedIfTrue ∧ w.saidInAnswer)) ∧ ¬ w.talkWithIntent

/-- 명예훼손의 고의. 모욕죄(제311조)의 고의에는 위 법리를 넓히지 않는다. -/
def DefameIntent (w : World) : Prop := w.intent ∧ ¬ QuestionTalk w

/-- 사실 적시 명예훼손에서 공연성을 뺀 공통 요건(제307조, 제20조). -/
def Core (w : World) : Prop :=
  w.identified ∧ Eligible w ∧ w.factStated ∧ w.defames ∧ DefameIntent w ∧ ¬ w.socialNormOk

/-- 제307조와 정보통신망법 제70조의 공통 요건. -/
def Base (w : World) : Prop := Public w ∧ Core w

/-- 제307조 제1항. 제310조는 이 항에만 적용된다. -/
def G307Fact (w : World) : Prop := Base w ∧ ¬ Justified w

/-- 제307조 제2항. -/
def G307False (w : World) : Prop := Base w ∧ False_ w ∧ w.knewFalse

/-- 제308조 사자의 명예훼손. "공연히 허위의 사실을 적시하여". 요건 구조는 제307조 제2항과 같고 피해자가 사망자다. -/
def G308 (w : World) : Prop := Base w ∧ False_ w ∧ w.knewFalse ∧ w.victim = some .deceased

/-- "신문, 잡지 또는 라디오 기타 출판물"(제309조 제1항).
[법리 press_publication] (97도133, 97도158, 99도3048) 기타 출판물은 등록·출판된 제본인쇄물에 준하는 유통성·통용성이 있어야 한다. -/
def PressMedium (w : World) : Prop :=
  w.medium = some .newspaper ∨ w.medium = some .magazine ∨ w.medium = some .radio
    ∨ (w.medium = some .printed ∧ w.circulable)

/-- [법리 press_indirect] (2000도3045) 기사의 취재·작성과 직접 연관이 없는 사람에게 알렸을 뿐이면, 특별한 사정이 없는 한 보도된 기사에 책임이 없다. -/
def PressLink (w : World) : Prop := w.toldTo ≠ some .nonJournalist ∨ w.reportExpected

/-- 비방할 목적(제309조, 정보통신망법 제70조).
[법리] 적시한 사실이 공공의 이익에 관한 것이면 특별한 사정이 없는 한 비방할 목적은 부인된다. -/
def Aim (w : World) : Prop := w.slanderPurpose ∧ (¬ w.publicInterest ∨ w.specialMalice)

/-- 제309조 제1항. [법리] 출판물 등에 의한 명예훼손에는 공연성이 필요하지 않다(2020도5813). -/
def G309Fact (w : World) : Prop := PressMedium w ∧ PressLink w ∧ Aim w ∧ Core w

/-- 제309조 제2항. -/
def G309False (w : World) : Prop := PressMedium w ∧ PressLink w ∧ Aim w ∧ Core w ∧ False_ w ∧ w.knewFalse

/-- 정보통신망법 제70조 제1항(구 제61조 제1항). 법률 제6360호(시행 2001. 7. 1.)부터이고, 그 부칙 제4조는 시행 전
행위의 벌칙을 종전 규정에 맡긴다. -/
def G70Fact (w : World) : Prop := 20010701 ≤ w.actDate ∧ w.medium = some .internet ∧ Aim w ∧ Base w

/-- 정보통신망법 제70조 제2항(구 제61조 제2항). -/
def G70False (w : World) : Prop :=
  20010701 ≤ w.actDate ∧ w.medium = some .internet ∧ Aim w ∧ Base w ∧ False_ w ∧ w.knewFalse

/-- 제311조 모욕(제20조). 제310조는 적용하지 않는다. -/
def G311 (w : World) : Prop :=
  Public w ∧ w.identified ∧ Eligible w ∧ w.insulting ∧ w.intent ∧ ¬ w.socialNormOk

/-- 군형법 제64조 제2항 "문서, 도화 또는 우상을 공시하거나 연설 또는 그 밖의 공연한 방법".
[법리 superior_open_method] 공연한 방법은 불특정 또는 다수인에게 공개적으로 자기의 주의·주장·의견을 분명히 알리는 수단이나 방식이고,
불특정 또는 다수인이 인식할 수 있는 상태("공연히")와 다르다. 공시·연설에 해당하거나 이에 상응하는 정도여야 한다.
곁에 있던 사람이 우연히 듣거나 본 것(`overheard`)은 알릴 목적으로 취한 수단이나 방식(s28)이 아니라서 들지 않는다
(2022도5937 전원합의체 s28, s29, s30, s44, s77. 99도3801 등을 변경). -/
def OpenMethod (w : World) : Prop :=
  w.delivery = some .posted ∨ w.delivery = some .speech ∨ (w.delivery = some .otherOpen ∧ w.comparableMethod)

/-- 군형법 제64조 제2항 상관모욕. 문언은 1962. 1. 20. 제정 때부터 거의 같다(2022도5937 s64~s66). -/
def G64Insult (w : World) : Prop :=
  w.victimSuperior ∧ OpenMethod w ∧ w.identified ∧ w.insulting ∧ w.intent ∧ ¬ w.socialNormOk

end VJK.Crim.DefamationLedger
