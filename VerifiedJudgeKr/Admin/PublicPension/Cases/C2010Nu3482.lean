import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울고등법원 2011-05-19 선고 2010누3482 (유족연금부지급처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2011-05-19_2010누3482.md` (sha256 `83aa79567c84063a…`).
문장 대장: `docs/opens65/ledger/2010누3482.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2010Nu3482

namespace I1

/-!
## 쟁점 2010누3482-1 — 검증용(사후 검증)

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s45] 원문: "원고의 군인연금법상의 유족연금 수급권은 소외 1의 사망일로부터 5년이 경과한 1981. 7. 8. 시효의 완성으로 소멸하였다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고는 2009. 2.경 피고에게 군인연금법에 따른 유족연금의 지급을 청구하였으나" -/
  f1 : w.right = some (.abstract .survivor)
  /-- [s45] 원문: "소외 1이 퇴역연금을 받다가 1976. 7. 8. 사망한 사실은 앞서 인정한 바이므로" -/
  f2 : w.diedOn = some 19760708
  /-- [s19] 원문: "원고는 2009. 2.경 피고에게 군인연금법에 따른 유족연금의 지급을 청구하였으나" -/
  f3 : ∃ d, w.acts = some [.claim d] ∧ 20090201 ≤ d ∧ d ≤ 20090228

theorem holding (w : World) (hf : Findings w) : Expired w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f3
  refine ⟨19760708, by simp [AccruedOn, hf.f1, hf.f2], _, hd, Or.inl ⟨_, List.mem_singleton.mpr rfl, _, rfl⟩, ?_⟩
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
    right := some (.abstract .survivor)
    diedOn := some 19760708
    acts := some [.claim 20090215] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010누3482-2 — 검증용(사후 검증)

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s49] 원문: "이 사건에 관하여 보건대, 앞서 인정한 바와 같이 비록 소외 1이 1972. 11. 1. 북파된 후 연락이 두절되었는데도 피고가 40년이 경과하도록 원고 등에게 그의 사망 여부에 대하여 알려주지 않고 그의 생존을 전제로 퇴역연금을 지급해 오다가 원고 등이 민원을 제기하자 2005. 5. 3.경에 이르러서야 비로소 소외 1이 사망한 것으로 의결한 후 그와 같은 사실을 통지한 사정이 있기는 하나, 다른 한편, 을 제2, 3호증의 각 기재에 변론 전체의 취지를 종합하여 인정되는 다음과 같은 사정, 즉 ① 소외 1이 장기간 연락두절되었다 하더라도 곧바로 그가 사망하였다고 단정하기는 어려웠을 것으로 보이고, 당시의 시대적 상황과 피고 공작의 성격상 소외 1이 북파되었다가 전사하였음이 밝혀진 뒤에도 원고 등에게 즉시 이를 알리는 것이 쉽지 않았을 것으로 보이는 점, ② 피고가 이 사건 처분 전까지 원고 등에게 퇴역연금으로 합계 393,976,350원을 지급하였는데 이는 그때까지 원고 등이 받을 수 있었던 유족연금 합계 265,059,840원을 초과하는 점, ③ 특수임무수행자보상심의위원회가 2009. 5. 11. 원고 등에게 특수임무수행자 보상에 관한 법률에 따라 소외 1의 사망시기와 사망의 통보지연 여부를 고려하여 원고 등에게 별도로 합계 252,786,640원의 보상금을 지급한 점 등을 종합하여 보면, 피고가 원고의 유족연금 수급권이 시효가 완성되어 소멸하였다고 주장하며 그 채무이행을 거절하는 것이 원고 등을 보호할 필요성에 비하여 현저히 부당하거나 불공평하게 되는 경우에 해당한다고 볼 수 없다."

**미증명** (other): 순환: 시효 완성 주장이 권리남용인지가 다툰 점이고, 규칙의 `¬ abuse`는 이에 대한 법원의 평가 그대로여서 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고는 2009. 2.경 피고에게 군인연금법에 따른 유족연금의 지급을 청구하였으나" -/
  f1 : w.right = some (.abstract .survivor)
  /-- [s45] 원문: "소외 1이 퇴역연금을 받다가 1976. 7. 8. 사망한 사실은 앞서 인정한 바이므로" -/
  f2 : w.diedOn = some 19760708
  /-- [s19] 원문: "원고는 2009. 2.경 피고에게 군인연금법에 따른 유족연금의 지급을 청구하였으나" -/
  f3 : ∃ d, w.acts = some [.claim d] ∧ 20090201 ≤ d ∧ d ≤ 20090228

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    right := some (.abstract .survivor)
    diedOn := some 19760708
    acts := some [.claim 20090215] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2010Nu3482
