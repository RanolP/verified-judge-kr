import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1996-05-10 선고 96누1900 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-05-10_96누1900.md` (sha256 `39c9be3b73438a7d…`).
문장 대장: `docs/gift44/ledger/96누1900.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C96Nu1900

namespace I1

/-!
## 쟁점 96누1900-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정된다(추정 요건을 갖췄다)
[s9] 원문: "증여해 줄 만한 재력이 있는 배우자인 위 소외인으로부터 증여받은 것으로 봄이 상당하다고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: fund_presumption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제29조의2" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s9] 원문: "원고가 이 사건 토지를 매수한 대금" -/
  f2 : w.fundKind = .acquisition
  /-- [s9] 원문: "취득할 당시 별다른 직업이 없고" -/
  f3 : w.regularJob = some false
  /-- [s9] 원문: "부동산이나 예금을 보유하고 있지 않았던" -/
  f4 : w.hasAssets = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고의 남편인 소외인은 콘크리트 타일 등의 제조업을 영위하여 왔고 전국 각지의 부동산을 수회 취득하는 등의 거래를 해오고 있는 등 상당한 재력이 있었다고 인정" -/
  a2 : w.donorWealth
  /-- [s9] 원문: "원고가 이 사건 토지를 매수한 대금은 그 출처가 불분명한 것" -/
  a3 : ¬ w.sourceExplained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FundTaxable w := by
  exact Or.inl ⟨Or.inl ⟨hf.f3, Or.inr hf.f4⟩, ha.a3, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    regularJob := some false
    hasAssets := some false
    donorWealth := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C96Nu1900
