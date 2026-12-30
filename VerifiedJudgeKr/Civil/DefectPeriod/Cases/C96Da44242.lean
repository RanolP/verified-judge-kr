import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1997-02-14 선고 96다44242 (손해배상(기)·공사대금)

원문: precedent-kr `민사/대법원/대법원_1997-02-14_96다44242_44259.md` (sha256 `4b080a09fd57cda5…`).
문장 대장: `docs/sale573/ledger/96다44242.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C96Da44242

namespace I1

/-!
## 쟁점 96다44242-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s9] 원문: "1년간의 제척기간을 규정한 민법 제670조가 적용되지 않는다"

이 판결이 스스로 세운 법리로 증명함: structure_special
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 건물을 공사대금 1억 9,800만 원에 신축하기로 하는 내용의 공사도급계약을 체결하고" -/
  f1 : w.basis = some .work
  /-- [s8] 원문: "지하 1층 지상 5층의 이 사건 건물" -/
  f2 : w.workKind = some .structure_
  /-- [s8] 원문: "피고가 같은 해 6.경 이 사건 건물을 완공하여 원고에게 인도하였으며" -/
  f3 : w.delivered.by_ = some 19920630
  /-- [s9] 원문: "공사수급인인 피고의 담보책임에 관하여 원·피고 사이에 아무런 약정이 없는 이 사건" -/
  f4 : w.clause = none

theorem holding (w : World) (hf : Findings w) : AtLeast w 60 := by
  have _ := hf.f3
  have _ := hf.f4
  exact atLeast60_of_structure w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .structure_
    delivered := ⟨none, some 19920630⟩
    clause := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C96Da44242
