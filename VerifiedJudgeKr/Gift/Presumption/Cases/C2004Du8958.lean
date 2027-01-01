import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 2005-04-14 선고 2004두8958 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-04-14_2004두8958.md` (sha256 `77261072f880af49…`).
문장 대장: `docs/gift44/ledger/2004두8958.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C2004Du8958

namespace I1

/-!
## 쟁점 2004두8958-1 — 보정용

법원의 결론: 증여로 추정된다(추정 요건을 갖췄다)
[s12] 원문: "특별한 사정이 없는 한 원고는 위 취득자금을 나승수로부터 증여받은 것으로 추정된다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: fund_presumption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제45조" -/
  f1 : w.statute = .inheritanceGiftTaxAct
  /-- [m2] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제45조" -/
  f2 : w.lawBefore = some 5582
  /-- [m4] 원문: "구 상속세및증여세법시행령(1997. 11. 10. 대통령령 제15509호로 개정되기 전의 것) 제34조" -/
  f3 : w.decreeBefore = some 15509
  /-- [s7] 원문: "이 사건 부동산의 취득자금 370,020,000원을 그의 아버지인 나승수로부터 증여받은 것으로 추정하여 증여세를 부과한 이 사건 처분" -/
  f4 : w.fundKind = .acquisition
  /-- [s7] 원문: "이 사건 부동산의 취득자금 370,020,000원" -/
  f5 : w.fundAmount = some 370020000
  /-- [s12] 원문: "원고는 이 사건 부동산을 취득할 당시 23세의 대학생으로서" -/
  f6 : w.regularJob = some false
  /-- [s12] 원문: "아무런 소득이 없었고" -/
  f7 : w.hasIncome = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "나승수는 주차장업, 부동산임대업 등의 사업을 영위하면서 수 필지의 부동산을 소유하고 있어 위 취득자금을 증여할 만한 충분한 재력이 있었다" -/
  a2 : w.donorWealth
  /-- [s12] 원문: "달리 기록을 살펴보아도 위 취득자금이 나승수로부터 차용한 것임을 인정할 만한 자료를 찾아볼 수 없다" -/
  a3 : ¬ w.sourceExplained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FundPresumed w := by
  exact ⟨Or.inl ⟨hf.f6, Or.inl hf.f7⟩, ha.a3, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5582
    decreeBefore := some 15509
    fundAmount := some 370020000
    regularJob := some false
    hasIncome := some false
    donorWealth := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C2004Du8958
