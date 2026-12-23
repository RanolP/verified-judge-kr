import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1991-07-23 선고 91누1721 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1991-07-23_91누1721.md` (sha256 `eba0cb5152cf7c14…`).
문장 대장: `docs/nts39/ledger/91누1721.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C91Nu1721

namespace I2

/-!
## 쟁점 91누1721-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s13] 원문: "같은 원고의 주장 사실을 인정하지 아니한 원심의 조처를 수긍할 수 있고"

**미증명** (no_facts): 판결문에 원고 2가 주주명부 등에 주주로 올라 있다는 사실, 원고 2와 특수관계인의 지분율, 특수관계의 내용, 납부고지일(조문 버전)을 말하는 인정사실 구절이 없다. Obligor39 w의 EligibleRole·Majority(ThresholdMet)·Pre1993이 증명되지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 2는 형식상의 주주에 불과하여 소외회사의 과점주주나 제2차 납세의무자가 될 수 없다는 같은 원고의 주장 사실을 인정하지 아니한 원심의 조처를 수긍할 수 있고" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C91Nu1721
