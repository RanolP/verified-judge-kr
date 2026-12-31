import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1994-09-09 선고 94누2459 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-09-09_94누2459.md` (sha256 `7b50e5ccfcdd922c…`).
문장 대장: `docs/devcharge5/ledger/94누2459.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C94Nu2459

namespace I1

/-!
## 쟁점 94누2459-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s9] 원문: "이 사건 부담금 부과처분이 부과대상에 해당하지 아니한 개발사업에 대하여 행하여진 것으로서 위법하다고 본 원심판결은 그 결론에 있어서 정당하다"

**미증명** (no_facts): 이 사건 사업의 인가일을 말하는 구절이 없어 최소 면적(MinArea)이 정해지지 않는다. 인가가 1992. 8. 25. 전이면 면적이 3,300㎡에 못 미치고 법 시행 전에 끝난 연접토지는 합산하지 못하므로 규모 요건을 갖추지 못한다는 것까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "민영아파트 1동 90세대를 신축하기 위한 이 사건 대지조성사업을 시행하였는데" -/
  f1 : w.kind ≠ some .landCategory
  /-- [s8] 원문: "이 사건 대지조성사업을 시행하였는데" -/
  f2 : w.landWork = some true
  /-- [s8] 원문: "토지 3,277㎡(원고의 지분은 1,041㎡)" -/
  f3 : w.permitArea = some 327700
  /-- [s8] 원문: "토지 4,373㎡(원고의 지분은 450.3㎡)" -/
  f4 : w.otherArea = some 437300
  /-- [s8] 원문: "위 토지에 연접한" -/
  f5 : w.touching = some true
  /-- [s9] 원문: "법 시행 이전에 이미 대지조성사업이 완료된 연접토지" -/
  f6 : w.otherExcluded = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.permitDate = some d → d < 19920825 → ¬ SizeMet w := by
  intro d hd hlt
  refine not_size_of_excluded w ⟨330000, 327700, ⟨d, hd, Or.inl ⟨hlt, rfl⟩⟩, ?_, by decide⟩ hf.f6
  have h1 := hf.f1
  have h3 := hf.f3
  unfold baseArea
  split
  · contradiction
  · exact h3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    landWork := some true
    permitArea := some 327700
    otherArea := some 437300
    touching := some true
    otherExcluded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C94Nu2459
