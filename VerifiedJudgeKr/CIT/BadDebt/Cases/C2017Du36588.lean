import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2017-09-07 선고 2017두36588 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-07_2017두36588.md` (sha256 `3e87a5b36ab20952…`).
원심: 대구고등법원 2017-01-20 선고 2015누7242, precedent-kr `세무/하급심/대구고등법원_2017-01-20_2015누7242.md` (sha256 `0d5ef5be9c8a4219…`).
제1심: 대구지방법원 2015-11-17 선고 2015구합22464, precedent-kr `세무/하급심/대구지방법원_2015-11-17_2015구합22464.md` (sha256 `ad3317ace574ab3b…`).
문장 대장: `docs/cit34/ledger/2017두36588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2017Du36588

namespace I1

/-!
## 쟁점 2017두36588-1 — 검증용(사후 검증)

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s14] 원문: "피합병법인의 합병등기일이 속하는 사업연도의 손금으로 산입하여야 한다는 취지로 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "씨앤우방으로부터 이를 인수하여 대손금으로 손금에 산입하였다" -/
  f1 : w.succeededByMerger = true
  /-- [제1심 대구지방법원 2015-11-17 선고 2015구합22464 · b9] 원문: "2011. 6. 29. 소외 1 회사를 흡수합병"
  상급심에서 파기·배척되지 않음: 원심(a11)이 제1심의 처분의 경위를 인용했고 b9는 고쳐지지 않았다(a12~a17). 상고는 기각되었고 합병일은 다툼이 없다. -/
  f2 : w.mergerDate = some 20110629
  /-- [제1심 대구지방법원 2015-11-17 선고 2015구합22464 · b43] 원문: "소외 2 회사는 경영악화로 인하여 2010. 6. 30. 폐업신고를 하였는바"
  상급심이 수긍함: [s14] "법인세법 시행령 제19조의2 제1항 제8호 및 제4항에 따라" -/
  f3 : w.ground = .insolvency

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 합병 당시 이미 객관적으로 확정되었으므로" -/
  a1 : w.confirmedBeforeMerger

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LossDeductible w := by
  intro h
  apply h.2.2.2.1
  refine ⟨hf.f1, ha.a1, Or.inl hf.f3, 20110629, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    succeededByMerger := true
    confirmedBeforeMerger := True
    ground := .insolvency
    mergerDate := some 20110629 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2017Du36588
