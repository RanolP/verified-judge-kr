import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대구고등법원 1987-02-05 선고 86나984 (손해배상청구사건)

원문: precedent-kr `민사/하급심/대구고등법원_1987-02-05_86나984.md` (sha256 `16ca4c0b50d1d90a…`).
문장 대장: `docs/sale573/ledger/86나984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C86Na984

namespace I1

/-!
## 쟁점 86나984-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s12] 원문: "원고들은 피고에 대하여 하자담보책임에 따른 권리행사를 재판외에서 하였다 할 것이니 피고의 위 주장도 역시 이유없다"

**미증명** (no_facts): 하자를 안 날의 인정이 없다. 1985. 4. 14.에 알았다는 말은 피고의 주장 부분에만 있다. 법원은 "안날로부터 6개월이 경과되기전인 1985.4.14."라고만 했는데 이를 전제로 받으면 결론을 그대로 받는 순환이다. 매수일(1984. 9. 23. 등)부터 세어도 6월을 넘어 매수일로 대신할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고들이 매수한 위 건물들은 보온, 방음, 방수 등이 제대로 되지 않아 이를 보수하지 아니하면 주거로 사용함에 큰불편이 있게 된 사실" -/
  f1 : w.basis = some .saleDefect
  /-- [s12] 원문: "1985.4.14. 피고에게 위 하자에 대한 보수를 요구하였음은 피고 스스로 자인하는 바이므로" -/
  f2 : w.demanded.by_ = some 19850414

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ExercisedBy w 19850414 ∧ (StartFrom w 19850414 → Timely w) := by
  refine ⟨Or.inl hf.f2, fun hs => ⟨by simp [NoRuin, hf.f1], 19850414, 19850414, 6, hs, by decide, Or.inl hf.f2, ?_, by decide⟩⟩
  exact Or.inr (Or.inl ⟨Or.inl hf.f1, by decide⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    demanded := ⟨none, some 19850414⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C86Na984
