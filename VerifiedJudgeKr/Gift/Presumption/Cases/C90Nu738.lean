import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1990-06-08 선고 90누738 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-08_90누738.md` (sha256 `af1c055a547f9f42…`).
문장 대장: `docs/gift44/ledger/90누738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C90Nu738

namespace I1

/-!
## 쟁점 90누738-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s8] 원문: "곧바로 그 취득자금을 그 남편으로부터 증여받은 것으로 추정할 수 없는 일이며, 달리 원고가 이를 증여받았다고 볼 증거도 없으므로 이 사건 과세처분이 위법하다고 한 취지인바, 원심의 이러한 인정판단은 수긍되고"

이 판결이 스스로 세운 법리로 증명함: own_means
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제29조의2" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s8] 원문: "원고가 부동산을 취득하면서 그 자금출처를" -/
  f2 : w.fundKind = .acquisition
  /-- [s8] 원문: "원고가 일정한 직업과 소득이 있고" -/
  f3 : w.regularJob = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 일정한 직업과 소득이 있고 장기간에 걸쳐 상당한 금액의 저축실적도 있다는 것" -/
  a1 : w.ownMeans
  /-- [s8] 원문: "달리 원고가 이를 증여받았다고 볼 증거도 없으므로" -/
  a2 : ¬ w.giftProven

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FundTaxable w := by
  rintro (h | h)
  · exact not_fundPresumed_of_ownMeans w hf.f3 ha.a1 h
  · exact ha.a2 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    regularJob := some true
    ownMeans := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C90Nu738
