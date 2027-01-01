import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2019-12-27 선고 2018두46780 (유족연금수급권이전대상자불가통보처분취소청구의소)

원문: precedent-kr `일반행정/대법원/대법원_2019-12-27_2018두46780.md` (sha256 `a0793bea06e7418e…`).
문장 대장: `docs/opens65/ledger/2018두46780.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2018Du46780

namespace I1

/-!
## 쟁점 2018두46780-1 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다고 할 수 없다
[s51] 원문: "구체적 유족연금수급권 자체가 독립하여 시효로 소멸하는 것은 아니다"

**미증명** (other): 순환: 이전받은 유족연금수급권이 추상적 청구권으로 돌아가지 않고 구체적 수급권(기본권)으로 남아 독립해 시효에 걸리지 않는지가 다툰 점이다(s16, s28, s51). 규칙의 `basic`을 고르면 `AccruedOn`이 정의로 거짓이 되어 다른 사실 없이 결론이 나온다. 이전된 권리를 `basic`으로 적는 것은 그 점에 대한 법원의 판단(s49-s51)을 사실로 받는 것이어서 전제로 쓰지 않았다. 지급결정을 받은 사람은 소외 3이고(s12) 원고와 소외 2가 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2016. 7.경 피고에게 유족연금수급권 이전 청구를 하였다" -/
  f2 : ∃ d, w.acts = some [.claim d] ∧ 20160701 ≤ d ∧ d ≤ 20160731

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acts := some [.claim 20160715] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두46780-2 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s52] 원문: "5년이 경과하도록 청구되지 않은 부분은 각 시효가 완성되어 소멸하였으므로"

이 판결이 스스로 세운 법리로 증명함: monthly_from_payday
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "2009. 11.분부터 월별 유족연금을 지급받을 수 있으나, 월별 수급권에 대한 소멸시효가 2009. 11. 25.부터 매달 기산되어 5년이 경과하도록 청구되지 않은 부분" -/
  f1 : ∃ m, w.right = some (.monthly m) ∧ 200911 ≤ m ∧ m ≤ 201106
  /-- [s14] 원문: "원고와 소외 2는 위와 같은 사유로 소외 3과 소외 4가 각 유족연금수급권을 상실하였음을 이유로, 2016. 7.경 피고에게 유족연금수급권 이전 청구를 하였다" -/
  f2 : ∃ d, w.acts = some [.claim d] ∧ 20160701 ≤ d ∧ d ≤ 20160731

theorem holding (w : World) (hf : Findings w) : Expired w := by
  obtain ⟨m, hr, hm1, hm2⟩ := hf.f1
  obtain ⟨d, hd, h1, h2⟩ := hf.f2
  refine ⟨payday m, by simp [AccruedOn, hr], _, hd, Or.inl ⟨_, List.mem_singleton.mpr rfl, _, rfl⟩, ?_⟩
  intro x hx e he
  simp at hx
  subst hx
  simp [Act.exerciseDate] at he
  subst he
  exact Nat.lt_of_lt_of_le (Nat.lt_of_le_of_lt
    (Nat.add_le_add_right (Nat.add_le_add_right (Nat.mul_le_mul_right 100 hm2) 25) 50000) (by decide)) h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    right := some (.monthly 200911)
    acts := some [.claim 20160715] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2018Du46780
