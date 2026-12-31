import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2013-03-28 선고 2012다203461 (추심금)

원문: precedent-kr `민사/대법원/대법원_2013-03-28_2012다203461.md` (sha256 `472d12c1f3de7b05…`).
문장 대장: `docs/seiz246/ledger/2012다203461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2012Da203461

namespace I1

/-!
## 쟁점 2012다203461-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s10] 원문: "전승지원금채권은 성질상 양도가 금지된 것으로서 강제집행의 대상이 될 수 없는 채권이라 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: state_grant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "국가나 지방자치단체가 중요무형문화재 보유자에게만 지급하는 금원" -/
  f1 : w.kind = some .subsidy
  /-- [s7] 원문: "국가나 지방자치단체가 중요무형문화재 보유자에게만 지급하는 금원" -/
  f2 : w.grantOnlyTo = some true
  /-- [s7] 원문: "중요무형문화재 전수 교육에 필요한 경비 명목으로 사용하도록" -/
  f3 : w.grantEarmarked = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  exact ExemptScope.stateGrant hf.f1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .subsidy
    grantOnlyTo := some true
    grantEarmarked := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2012Da203461
