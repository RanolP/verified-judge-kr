import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1984-04-24 선고 83누717 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_83누717.md` (sha256 `2533c43aa92dc453…`).
문장 대장: `docs/pit88/ledger/83누717.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu717

namespace I1

/-!
## 쟁점 83누717-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s13] 원문: "원심판시는 정당"

이 판결이 스스로 세운 법리로 증명함: partition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "합의에 의한 공유물분할의 방법으로" -/
  f1 : w.form = some .coOwnedPartition
  /-- [s10] 원문: "각기 아무런 대가없이 소유권이전등기를 마쳐 각 단독소유로 되었는데 그 소유평수에 차이가 있긴 하나 그 위치, 사용가치, 가격 등에 비추어 공평하게 분할되었다" -/
  f2 : w.excessSettled = false

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1, hf.f2] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .coOwnedPartition
    excessSettled := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C83Nu717
