import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1998-03-10 선고 98두229 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-10_98두229.md` (sha256 `3fa858fc5172741c…`).
문장 대장: `docs/pit88/ledger/98두229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du229

namespace I1

/-!
## 쟁점 98두229-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s9] 원문: "그 공유지분의 취득가액을 위 소외인들 명의로 공유등기가 경료된 때의 기준시가로 본 원심의 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: basis_partition, partition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 토지 중 소외 1, 소외 2 명의의 각 지분에 관하여 소유권이전등기를 경료받은 것" -/
  f1 : w.asset = some .realEstate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "공유물을 분할한 것이라 하여" -/
  a1 : w.form = some .coOwnedPartition

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.excessSettled = false → ¬ Transfer w ∧ BasisFromFirst w := by
  intro hx
  have h0 : ¬ Onerous w := by simp [Onerous, ha.a1, hx]
  exact ⟨fun h => h0 h.1.2, Or.inl ha.a1, h0⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .coOwnedPartition }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du229
