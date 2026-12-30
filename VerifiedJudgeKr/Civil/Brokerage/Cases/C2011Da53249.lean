import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-06-28 선고 2011다53249 (공제금지급)

원문: precedent-kr `민사/대법원/대법원_2012-06-28_2011다53249.md` (sha256 `9d5ad589392d6fe0…`).
문장 대장: `docs/broker33/ledger/2011다53249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da53249

namespace I1

/-!
## 쟁점 2011다53249-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s11] 원문: "2007. 4.경으로부터 공제금청구권의 소멸시효기간 2년이 경과하여 시효가 완성된 후인 2010. 2. 12.에야 제기되었음을 알 수 있다"

**미증명** (vocab_gap): 공제사고가 발생한 때와 이를 알 수 있었던 때를 "2007. 4.경"이라고만 해 날짜 필드로 옮길 수 없다. 그 때가 언제인지가 쟁점이기도 해 knowableFrom을 받으면 순환이다. 두 때가 2007년 4월 말 이전이면 시효가 완성된다는 조건부 명제만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2010. 2. 12.에야 제기되었음" -/
  f1 : w.suedOn = some 20100212

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ a s, w.accidentDate = some a → w.knowableFrom = some s → a ≤ 20070430 → s ≤ 20070430 → PoolBarred w := by
  intro a s h1 h2 h3 h4
  refine ⟨a, s, 20100212, h1, h2, hf.f1, ?_⟩
  have h5 : poolYears a = 2 := if_neg (by intro h; exact absurd (Nat.le_trans h h3) (by decide))
  rw [h5]
  have h6 : nextDay s ≤ 20080101 := by
    unfold nextDay
    revert h4
    generalize monthDays (s/10000) (s/100%100) = k
    simp only []
    unfold Date at *
    intro h4
    split
    · omega
    · split <;> omega
  exact Nat.le_trans (Nat.add_le_add_right h6 _) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suedOn := some 20100212 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2011Da53249
