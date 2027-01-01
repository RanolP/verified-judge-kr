import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2014-06-26 선고 2012두911 (국세부과취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-26_2012두911.md` (sha256 `fc0baf6ba9a12b32…`).
문장 대장: `docs/nts81/ledger/2012두911.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2012Du911

namespace I1

/-!
## 쟁점 2012두911-1 — 보정용

법원의 결론: 그 처분(조사결정)은 위법하다
[s20] 원문: "그 과세처분이 위법함을 전제로 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: selection
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2006. 9. 6. 원고에게 조사대상세목란에" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20060906 ≤ d
  /-- [s22] 원문: "서울지방국세청 소속 세무공무원이 원고와 소외인에 대한 세무조사결과를 기초로 하여" -/
  f2 : w.laterFormalAudit = true
  /-- [s23] 원문: "구 국세기본법 제81조의5 제2항 제1호, 제4호, 제5호 또는 제4항에 따른 세무조사대상 선정사유가 있다는 피고들의 주장" -/
  f3 : w.selectionRaised = some [.cooperationBreach, .clearMaterial, .diligenceAnalysis, .decidedTax]
  /-- [s22] 원문: "조사적출보고서를 작성한 후 이를 피고들에게 과세자료로 통보하자" -/
  f4 : w.basedOnAudit = true
  /-- [s22] 원문: "부가가치세를 증액하여 경정·고지하고, 피고 강남세무서장은 2007. 8. 17. 원고에게 2002년부터 2005년 귀속분 종합소득세를 증액하여 경정·고지" -/
  f5 : w.dispTax = .vat ∨ w.dispTax = .income

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고가 세법이 정하는 신고 등 각종 납세협력의무를 이행하지 아니하였다고 인정할 아무런 증거가 없고" -/
  a1 : ¬ w.selHeld .cooperationBreach
  /-- [s23] 원문: "원고의 신고내용 자체에 탈루나 오류의 혐의를 인정할 만한 명백한 자료를 갖고 있지 아니하였으며" -/
  a2 : ¬ w.selHeld .clearMaterial
  /-- [s23] 원문: "원고의 신고내용에 대한 성실도 분석결과 불성실혐의가 있다고 볼 수도 없고" -/
  a3 : ¬ w.selHeld .diligenceAnalysis

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SelectionDefect w := by
  refine ⟨?_, hf.f2, ⟨_, hf.f3, fun g hg => ?_⟩, hf.f4⟩
  · obtain ⟨d, hd, h⟩ := hf.f1
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · simp at hg
    rcases hg with rfl | rfl | rfl | rfl
    · exact ha.a1
    · exact ha.a2
    · exact ha.a3
    · intro h
      rcases hf.f5 with h5 | h5 <;> simp [SelectionEstablished, h5] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auditStart := some 20060906
    laterFormalAudit := true
    basedOnAudit := true
    selectionRaised := some [.cooperationBreach, .clearMaterial, .diligenceAnalysis, .decidedTax]
    dispTax := .vat }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2012Du911
