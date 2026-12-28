import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2012-11-15 선고 2011다56491 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2012-11-15_2011다56491.md` (sha256 `5477ed01d26a90e4…`).
문장 대장: `docs/sale573/ledger/2011다56491.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2011Da56491

namespace I1

/-!
## 쟁점 2011다56491-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "위 손해배상청구권이 시효로 소멸하였는지 여부에 관하여는 아무런 판단을 하지 아니한 채"

**미증명** (court_undetermined): 담보책임의 손해배상청구권에 제척기간과 따로 소멸시효가 적용된다는 법리만 밝히고, 시효로 소멸하였는지를 심리하도록 파기환송했다. 인도일·행사일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "민법상 수급인의 하자담보책임인 이 사건 아파트의 하자보수에 갈음한 손해배상청구권" -/
  f1 : w.basis = some .work
  /-- [s11] 원문: "이 사건 아파트의 하자보수에 갈음한 손해배상청구권" -/
  f2 : w.workKind = some .structure_

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .structure_ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2011Da56491
