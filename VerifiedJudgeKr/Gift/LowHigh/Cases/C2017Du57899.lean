import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2019-04-11 선고 2017두57899 (증여세경정거부처분취소[신주인수권부사채 거래의 증여세 과세요건에 관한 사건])

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두57899.md` (sha256 `4f346d28ab146208…`).
원심: 서울고등법원 2017-07-14 선고 2016누40933, precedent-kr `세무/하급심/서울고등법원_2017-07-14_2016누40933.md` (sha256 `ea3d81fb2322840b…`).
문장 대장: `docs/gift35/ledger/2017두57899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2017Du57899

namespace I3

/-!
## 쟁점 2017두57899-3 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s44] 원문: "원심의 판단에 상고이유 주장과 같이 구 상증세법 제2조 제4항, 제40조 제1항 제1호 (가)목, 같은 항 제2호 (가)목, 제40조 제1항 제3호, 제35조 제2항, 제42조 제1항 제3호의 해석과 적용에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 법원이 든 이유는 '거래의 관행상 정당한 사유가 없다고 볼 수 없다'(s32, 대법원 수긍 s44)는 것이다. 이 경로로 ¬ Taxable w를 끌어내려면 거래상대방(산은캐피탈·신한캐피탈)이 원고의 특수관계인이 아니라는 인정이 있어야 하는데 그 구절이 없다(s39의 '특수관계가 없는 위 캐피탈회사들'은 이 사건 회사와의 관계로 읽힌다). 시가·대가의 금액도 없다('권면가의 4.5%'뿐). 정당한 사유 부분(¬ Unjustified w)만 부분 증명했다. (하급심 보강 후) 원심 a79는 거래상대방이 원고의 특수관계자가 아니라고 하지만 제42조 제3항(시행령 제31조의9)의 판단이다. 제35조 제2항의 특수관계(시행령 제26조 제4항)는 정의가 달라 ¬ Related w로 받지 않았다. 원심의 제35조 제2항 부분(a83~a90)에는 특수관계를 말한 인정이 없다. 두 판단을 같게 볼지는 사람이 정할 것이며, 같게 보면 ¬ Taxable w가 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 1. 1. 법률 제11609호로 개정되기 전의 것) 제35조 제2항" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 1. 1. 법률 제11609호로 개정되기 전의 것) 제35조 제2항" -/
  f2 : w.lawBefore = some 11609
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeBefore = none
  /-- [s10] 원문: "이 사건 회사가 2011. 6. 28. 사모의 형태로 신주인수권부사채를 발행하자, 산은캐피탈 주식회사(이하 ‘산은캐피탈’이라 한다)와 신한캐피탈 주식회사(이하 ‘신한캐피탈’이라 한다)는 같은 날 이 사건 회사로부터 신주인수권부사채를 취득하여 위 사채에서 분리된 이 사건 신주인수권을 원고에게 곧바로 매도한 사실" -/
  f4 : w.dealDate = some 20110628 ∧ w.direction = .lowPurchase
  /-- [s10] 원문: "신주인수권부사채를 취득하여 위 사채에서 분리된 이 사건 신주인수권을 원고에게 곧바로 매도한 사실" -/
  f5 : w.convertible = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "합리적인 경제인의 관점에서 거래의 관행상 정당한 사유가 없다고도 볼 수 없으므로" -/
  a1 : ¬ w.noJustification

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Unjustified w := by
  exact not_unjustified_of_justified w ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11609
    dealDate := some 20110628
    convertible := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.LowHigh.Cases.C2017Du57899
