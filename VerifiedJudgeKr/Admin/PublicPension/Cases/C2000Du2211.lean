import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2000-07-04 선고 2000두2211 (공무원재직기간합산처리거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-07-04_2000두2211.md` (sha256 `b6e008bb071d6f6a…`).
문장 대장: `docs/opens65/ledger/2000두2211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2000Du2211

namespace I1

/-!
## 쟁점 2000두2211-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s11] 원문: "재직기간 합산처리를 거부한 이 사건 처분을 적법하다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: deadline_unknown_irrelevant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "같은 법 제23조 제2항에 해당하는 원고" -/
  f1 : w.service = some .prior
  /-- [s11] 원문: "1998. 11. 21.에 이르러 피고에 대하여 재직기간 합산신청을 한" -/
  f2 : w.appliedOn = some 19981121
  /-- [s11] 원문: "1995. 12. 31. 현재 재직 중인 공무원으로서" -/
  f3 : w.inOffice19951231 = some true
  /-- [s11] 원문: "1995. 12. 31. 현재 재직 중인 공무원으로서 같은 법 제23조 제2항에 해당하는 원고" -/
  f4 : ∃ r, w.rehiredOn = some r ∧ r ≤ 19951231

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  obtain ⟨r, hr, hle⟩ := hf.f4
  simp only [Counted, hf.f1]
  rintro ⟨⟨_, ⟨_, a, ha, h⟩ | ⟨_, a, ha, h, _⟩⟩, _⟩
  · rw [hf.f2] at ha
    cases ha
    simp [hr] at h
    exact absurd (Nat.le_trans h.1 hle) (by decide)
  · rw [hf.f2] at ha
    cases ha
    exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .prior
    appliedOn := some 19981121
    inOffice19951231 := some true
    rehiredOn := some 19900101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2000Du2211
