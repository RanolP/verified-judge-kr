import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2019-09-09 선고 2018두66456 (퇴직금및퇴직수당거부처분무효확인등·재직기간합산확인등)

원문: precedent-kr `일반행정/대법원/대법원_2019-09-09_2018두66456_66463.md` (sha256 `0b2c82e3df706479…`).
문장 대장: `docs/opens65/ledger/2018두66456.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2018Du66456

namespace I1

/-!
## 쟁점 2018두66456-1 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s10] 원문: "제81조 제1항에서 정한 5년의 시효기간이 경과하였다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 번역군무원에서 퇴직한 다음 날인 1992. 10. 1.부터" -/
  f1 : w.exit = some (.actual 19920930)
  /-- [s10] 원문: "원고가 피고에게 퇴직급여 지급을 청구한 2015. 6.경에는" -/
  f2 : ∃ d, w.acts = some [.claim d] ∧ 20150601 ≤ d ∧ d ≤ 20150630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "1992. 10. 1.부터 퇴직급여 지급청구권의 소멸시효가 기산되어" -/
  a1 : w.right = some (.abstract .onExit)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f2
  refine ⟨19920930, by simp [AccruedOn, ha.a1, hf.f1, Exit.date], _, hd, Or.inl ⟨_, List.mem_singleton.mpr rfl, _, rfl⟩, ?_⟩
  intro x hx e he
  simp at hx
  subst hx
  simp [Act.exerciseDate] at he
  subst he
  exact Nat.lt_of_lt_of_le (by decide) h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exit := some (.actual 19920930)
    acts := some [.claim 20150615]
    right := some (.abstract .onExit) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두66456-2 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s19] 원문: "원심이 들고 있는 사정만으로는 피고가 소멸시효의 완성을 주장하는 것이 권리남용에 해당한다고 보기 어렵다"

**미증명** (other): 순환: 시효기간의 경과는 사실에서 나오지만(쟁점 1), 권리남용이 아니라는 결론은 법원이 다툰 점에 대해 내린 평가(¬ w.abuse)를 받아야만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 번역군무원에서 퇴직한 다음 날인 1992. 10. 1.부터" -/
  f1 : w.exit = some (.actual 19920930)
  /-- [s10] 원문: "원고가 피고에게 퇴직급여 지급을 청구한 2015. 6.경에는" -/
  f2 : ∃ d, w.acts = some [.claim d] ∧ 20150601 ≤ d ∧ d ≤ 20150630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "1992. 10. 1.부터 퇴직급여 지급청구권의 소멸시효가 기산되어" -/
  a1 : w.right = some (.abstract .onExit)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exit := some (.actual 19920930)
    acts := some [.claim 20150615]
    right := some (.abstract .onExit) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2018Du66456
