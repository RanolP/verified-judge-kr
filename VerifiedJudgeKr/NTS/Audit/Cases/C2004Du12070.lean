import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2006-06-02 선고 2004두12070 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-06-02_2004두12070.md` (sha256 `43a51e889b1e400d…`).
문장 대장: `docs/nts81/ledger/2004두12070.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2004Du12070

namespace I1

/-!
## 쟁점 2004두12070-1 — 보정용

법원의 결론: 그 처분(조사결정)은 위법하다
[s8] 원문: "원심의 이러한 인정과 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: reaudit_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "서울지방국세청장은 1999. 11.경 원고의 개인제세 전반에 관하여 특별세무조사를 한다는 명목으로" -/
  f1 : ∃ d, w.auditStart = some d ∧ 19990101 ≤ d
  /-- [s7] 원문: "임대수입을 일부 누락한 사실 등을 밝혀내고" -/
  f2 : w.priorCollected = some true
  /-- [s7] 원문: "부가가치세의 탈루 여부에 대하여 세무조사를 벌인 결과" -/
  f3 : w.priorFormalAudit = true
  /-- [s7] 원문: "특별세무조사를 한다는 명목으로" -/
  f4 : w.laterFormalAudit = true
  /-- [s7] 원문: "피고는 그 세무조사 결과에 따라 부가가치세액을 증액하는 이 사건 재경정처분을 한 사실" -/
  f5 : w.basedOnAudit = true
  /-- [s7] 원문: "부가가치세액을 증액하는 이 사건 재경정처분" -/
  f6 : w.dispTax = .vat
  /-- [s7] 원문: "이미 부가가치세 경정조사가 이루어진 과세기간에 대하여 다시 임대수입의 누락 여부, 매입세액의 부당공제 여부 등에 관하여 조사를 하였고" -/
  f7 : ∃ p, (Tax.vat, p) ∈ w.priorScope ∧ (Tax.vat, p) ∈ w.laterScope
  /-- [s9] 원문: "명백한 자료에 기초하여 이 사건 세무조사를 하였다거나, 또는 2 이상의 사업연도와 관련하여 잘못이 있다고 보고" -/
  f8 : w.reauditRaised = some [.clearMaterial, .multiPeriod]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "명백한 자료에 기초하여 이 사건 세무조사를 하였다거나, 또는 2 이상의 사업연도와 관련하여 잘못이 있다고 보고 이 사건 세무조사에 착수한 것으로 인정할 수는 없으므로" -/
  a1 : ¬ w.reauditHeld .clearMaterial
  /-- [s9] 원문: "2 이상의 사업연도와 관련하여 잘못이 있다고 보고 이 사건 세무조사에 착수한 것으로 인정할 수는 없으므로" -/
  a2 : ¬ w.concreteAtStart

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ReauditDefect w := by
  refine ⟨⟨?_, ⟨hf.f2, Or.inl hf.f3⟩, ?_, ?_⟩, Or.inl hf.f4, hf.f5⟩
  · obtain ⟨d, hd, h⟩ := hf.f1
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · refine Or.inl ?_
    rw [hf.f6]
    exact hf.f7
  · rintro ⟨l, hl, g, hg, he⟩
    rw [hf.f8] at hl
    cases hl
    simp at hg
    rcases hg with rfl | rfl
    · exact ha.a1 he.1
    · exact ha.a2 he.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .vat
    auditStart := some 19991101
    priorCollected := some true
    priorFormalAudit := true
    laterFormalAudit := true
    priorScope := [(.vat, 1)]
    laterScope := [(.vat, 1)]
    basedOnAudit := true
    reauditRaised := some [.clearMaterial, .multiPeriod] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2004Du12070
