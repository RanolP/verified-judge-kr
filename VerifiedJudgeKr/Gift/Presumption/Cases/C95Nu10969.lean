import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1996-02-23 선고 95누10969 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-02-23_95누10969.md` (sha256 `d1c1a906381d4490…`).
문장 대장: `docs/gift44/ledger/95누10969.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C95Nu10969

namespace I1

/-!
## 쟁점 95누10969-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s9] 원문: "그 자금을 남편으로부터 증여받은 것으로 단정할 수 없다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: own_means
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제29조의2" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s9] 원문: "이 사건 부동산 취득자금의 일부인 금 183,409,000원 중 금 84,189,000원을 제외한 나머지 자금" -/
  f2 : w.fundKind = .acquisition
  /-- [s9] 원문: "원고가 간호사 및 조산원으로서" -/
  f3 : w.regularJob = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고에게 상당한 수입이 예상되는 직업이 있었고 또 그로 인하여 실제로도 상당한 소득이 있었던 것으로 인정되는 이상" -/
  a1 : w.ownMeans

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FundPresumed w := by
  exact not_fundPresumed_of_ownMeans w hf.f3 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    regularJob := some true
    ownMeans := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C95Nu10969
