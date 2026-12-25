import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2005-10-13 선고 2005두5505 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-10-13_2005두5505.md` (sha256 `7d21afe812b41369…`).
문장 대장: `docs/ntc9/ledger/2005두5505.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2005Du5505

namespace I1

/-!
## 쟁점 2005두5505-1 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s14] 원문: "위와 같은 위법은 판결 결과에 영향을 미쳤다고 할 것이므로 이 점을 지적하는 상고이유의 주장은 이유 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 양도소득세의 세율에 관한 기재가 누락되어" -/
  f1 : w.tax = some .income
  /-- [s14] 원문: "납세고지서를 비롯한 위 각 문서에는 이 사건 양도소득세의 세율에 관한 기재가 누락되어" -/
  f2 : .rate ∈ w.missing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "하자를 사전에 보완할 수 있는 적법한 서면을 원고들 등에게 교부하였음을 인정할 자료도 없는바" -/
  a1 : .rate ∈ w.priorLacks

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Defective w := by
  exact ⟨.rate, .incomeBase .rate hf.f1 (Or.inr rfl), hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    missing := [.rate]
    priorLacks := [.rate] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2005Du5505
