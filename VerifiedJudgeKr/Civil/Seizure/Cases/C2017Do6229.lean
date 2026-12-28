import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2017-08-18 선고 2017도6229 (강제집행면탈)

원문: precedent-kr `형사/대법원/대법원_2017-08-18_2017도6229.md` (sha256 `ca4b9c848a783333…`).
문장 대장: `docs/seiz246/ledger/2017도6229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2017Do6229

namespace I1

/-!
## 쟁점 2017도6229-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "산업재해보상보험법 제52조의 휴업급여를 받을 권리" -/
  f1 : w.kind = some .publicPension
  /-- [s10] 원문: "같은 법 제88조 제2항에 의하여 압류가 금지" -/
  f2 : w.banInForce = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  exact ExemptScope.special hf.f1 (by simp) hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .publicPension
    banInForce := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2017Do6229
