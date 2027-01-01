import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2000-11-28 선고 2000두5746 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-11-28_2000두5746.md` (sha256 `63f389f2c4d36b77…`).
문장 대장: `docs/ltx106/ledger/2000두5746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2000Du5746

namespace I1

/-!
## 쟁점 2000두5746-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s8] 원문: "원고가 이 사건 토지를 1990. 5. 31. 이전부터 소유하여 온 것으로 볼 수는 없고"

이 판결이 스스로 세운 법리로 증명함: merger_new_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "상수원보호구역 안의 임야인 이 사건 토지" -/
  f1 : w.forest = some .waterSource
  /-- [s8] 원문: "원고가 1996. 1. 27. 흡수합병함으로써" -/
  f2 : w.acqMode = some .merger
  /-- [s8] 원문: "원고가 1996. 1. 27. 흡수합병함으로써" -/
  f3 : w.acqDate = some 19960127
  /-- [s8] 원문: "1996년, 1997년, 1998년분 종합토지세" -/
  f4 : 19960101 ≤ w.taxDate ∧ w.taxDate ≤ 19981231

theorem holding (w : World) (hf : Findings w) : ¬ SepForest w := by
  intro ⟨_, _, h⟩
  rcases h with ⟨d, hd, hle⟩ | ⟨hm, _⟩ | ⟨_, h2⟩
  · rw [hf.f3] at hd; injection hd with hd; subst hd; exact absurd hle (by decide)
  · rw [hf.f2] at hm; simp at hm
  · exact absurd (Nat.le_trans h2 hf.f4.2) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    forest := some .waterSource
    acqMode := some .merger
    acqDate := some 19960127
    taxDate := 19981231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2000Du5746
