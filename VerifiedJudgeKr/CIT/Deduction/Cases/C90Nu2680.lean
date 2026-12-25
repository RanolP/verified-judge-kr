import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1990-06-26 선고 90누2680 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-26_90누2680.md` (sha256 `bf1ac95f21353abf…`).
문장 대장: `docs/cit19/ledger/90누2680.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C90Nu2680

namespace I1

/-!
## 쟁점 90누2680-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s11] 원문: "원심의 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 다툼은 광고비가 자기 사업과 직접 관련이 있는가 하나다. 원심의 그 판단을 받으면 결론을 되풀이하고, 사정(그룹 공동광고, 준비 중)을 관련성으로 잇는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "3개회사 공동명의로 또는 명성그룹의 이름으로 "명성콘도 할부분양"이라는 제하의 콘도미니움 분양광고를 게재한 사실" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C90Nu2680
