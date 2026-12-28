import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대전지방법원 2009-08-11 선고 2007가단37506 (손해배상(기))

원문: precedent-kr `민사/하급심/대전지방법원_2009-08-11_2007가단37506.md` (sha256 `e468833b970ce851…`).
문장 대장: `docs/sale573/ledger/2007가단37506.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2007GaDan37506

namespace I1

/-!
## 쟁점 2007가단37506-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s50] 원문: "하자담보책임을 이유로 피고에 대하여 이 사건 토지의 하자로 인한 손해배상청구권을 행사하였다고 할 것이므로, 피고의 위 주장은 이유 없다"

**미증명** (no_facts): 원고가 하자를 안 날의 인정이 없다. 2006. 3. 19.경 통보받았다는 말은 피고의 주장에만 있고, 2006. 3. 13.은 뒤의 매수인이 폐기물을 발견한 날이다. "안 날로부터 6개월 내에 … 행사하였다"는 문장은 결론이라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "‘매매목적물의 하자’에 해당한다 할 것인바" -/
  f1 : w.basis = some .saleDefect
  /-- [s48] 원문: "2007. 6. 27. 피고를 상대로 이 사건 소를 제기한 사실은 기록상 명백한바" -/
  f2 : w.sued = onDay 20070627

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s49] 원문: "피고에 대하여 손해배상 내지 구상권을 행사하겠다는 취지를 포함하고 있다고 봄이 상당하다" -/
  a1 : w.demanded.by_ = some 20060807

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ExercisedBy w 20060807 ∧ (StartFrom w 20060319 → Timely w) := by
  have _ := hf.f2
  refine ⟨Or.inl ha.a1, fun hs => ⟨20060319, 20060807, 6, hs, by decide, Or.inl ha.a1, ?_, by decide⟩⟩
  exact Or.inr (Or.inl ⟨Or.inl hf.f1, by decide⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    sued := onDay 20070627
    demanded := ⟨none, some 20060807⟩ }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2007GaDan37506
