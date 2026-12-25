-- 고치기 전(31b2df9e) 규칙에서 서던 잘못된 결론. 고친 뒤에는 컴파일되지 않아야 한다.
-- 실행: Lake 환경에서 `lake env lean docs/pit17/repro/bonus_excluded_before.lean`
import VerifiedJudgeKr.PIT.Dividend.Rules
open VJK VJK.PIT.Dividend

/-- 2005년 사건의 일반분(토지 제외) 재평가적립금 무상주가 '제외되지 않는다'. -/
theorem wrong : ¬ BonusExcluded { World.base with date := some 20050101, bonusSource := some .revaluation } := by
  rintro (h | ⟨_, h | h⟩ | ⟨h, _⟩)
  · simp [World.base] at h
  · obtain ⟨x, hx, hlt⟩ := h
    have e : (20050101 : Nat) = x := Option.some.inj hx
    subst e; exact absurd hlt (by decide)
  · obtain ⟨y, hy, _⟩ := h; simp [World.base] at hy
  · simp [World.base] at h

#print axioms wrong
