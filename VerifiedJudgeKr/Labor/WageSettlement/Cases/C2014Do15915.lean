import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2015-06-11 선고 2014도15915 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2015-06-11_2014도15915.md` (sha256 `a52140f2efa03b4b…`).
문장 대장: `docs/wage36/ledger/2014도15915.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2014Do15915

namespace I1

/-!
## 쟁점 2014도15915-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s19] 원문: "피고인을 이 사건 퇴직근로자들의 사용자로 판단하여 이 사건 공소사실을 유죄로 인정한 제1심의 판단을 정당하다고 판단한 것은"

**미증명** (circular): 다툰 점(피고인이 퇴직근로자들의 사용자인가)에 대한 판단 ¬ Employer w를 그대로 전제로 받아야만 ¬ Offense w가 나온다. 인정사실(지하층 공사만 하도급, 근로계약서의 사용자 기재 등 s12~s16)에서 사용자가 아니라는 것을 끌어내려면 사업주·사업경영담당자·사업주를 위하여 행위하는 자가 모두 아니라는 것이 필요한데 판결문은 셋째를 따로 판단하지 않았다. 심리미진으로 파기환송한 사건이기도 하다(s19).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제2조 제1항 제2호, 제36조, 제109조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 퇴직근로자들에게 임금의 지급의무를 부담하는 사용자라고 하기 어렵고" -/
  a1 : ¬ Employer w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [Employer, OutwardOwner, BusinessManager, ActualManager, model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2014Do15915
