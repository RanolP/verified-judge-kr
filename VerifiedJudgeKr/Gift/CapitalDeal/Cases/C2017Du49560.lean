import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-05-30 선고 2017두49560 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-05-30_2017두49560.md` (sha256 `184da5995c67f3ed…`).
문장 대장: `docs/gift38/ledger/2017두49560.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du49560

namespace I1

/-!
## 쟁점 2017두49560-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s37] 원문: "인수인에 해당함을 전제로 원고에게 증여세를 부과할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "제40조 제1항 제2호 (나)목을 적용하여" -/
  f1 : w.basis = some .convertible
  /-- [s12] 원문: "제40조 제1항 제2호 (나)목을 적용하여" -/
  f2 : w.cbItemNa = true
  /-- [s9] 원문: "원고에게 양도하였다" -/
  f3 : w.acquiredFromIssuer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "투자자의 지위에서 이자수익과 매도차익 등 투자수익을 얻을 목적으로 취득하였다고 봄이 타당" -/
  a1 : ¬ w.sellerUnderwriter

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact not_underwriterRoute_of hf.f3 ha.a1 (h.route hf.f1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    cbItemNa := true
    acquiredFromIssuer := some false
    sellerUnderwriter := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2017Du49560
