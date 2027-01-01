import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1987-12-22 선고 87누878 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-12-22_87누878.md` (sha256 `c713e973bf917bac…`).
문장 대장: `docs/prop107/ledger/87누878.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C87Nu878

namespace I1

/-!
## 쟁점 87누878-1 — hold-out(사후 검증)

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s11] 원문: "이 사건 건물에 대한 이 사건 재산세부과처분은 벌써 위법한 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "재산세납기개시일인 1986.5.16" -/
  f1 : w.taxDate = 19860516
  /-- [s11] 원문: "1986.7.1 건축물관리대장이 작성되어 그 때에 비로소 위 대장에 등재된 것으로 보인다" -/
  f2 : w.ledgerFirstEntry = some 19860701

theorem holding (w : World) (hf : Findings w) : w.holding ≠ some .installmentBuyer → ¬ Liable w := by
  have late : ∀ d, w.ledgerFirstEntry = some d → ¬ d ≤ w.taxDate := by
    intro d hd hle
    rw [hf.f2] at hd; injection hd with hd; subst hd
    rw [hf.f1] at hle; exact absurd hle (by decide)
  have h86 : ¬ 19870101 ≤ w.taxDate := by rw [hf.f1]; decide
  intro hn h
  rcases h with h | h | h | h | h | h | h | h
  · rcases h.1 with g | ⟨d, hd, hle⟩
    · exact h86 g
    · exact late d hd hle
  · obtain ⟨d, hd, hle⟩ := h.2.2.2.2.1
    exact late d hd hle
  · have g := h.2.2.1
    rw [TrusterPeriod, hf.f1] at g; exact absurd g (by decide)
  · have g := h.2.2
    rw [TrusteePeriod, hf.f1] at g; exact absurd g (by decide)
  · exact hn h.1
  · have g := h.2; rw [hf.f1] at g; exact absurd g (by decide)
  · rcases h.2.2.2.2.2.2 with g | ⟨d, hd, hle⟩
    · exact h86 g
    · exact late d hd hle
  · have g := h.2.2.2; rw [hf.f1] at g; exact absurd g (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19860516
    ledgerFirstEntry := some 19860701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C87Nu878
