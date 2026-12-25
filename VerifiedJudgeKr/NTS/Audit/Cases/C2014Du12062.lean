import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2015-02-26 선고 2014두12062 (세무조사결정행정처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-02-26_2014두12062.md` (sha256 `5f6877e96913d8b4…`).
문장 대장: `docs/nts81/ledger/2014두12062.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2014Du12062

namespace I1

/-!
## 쟁점 2014두12062-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s15] 원문: "2010 사업연도 법인세 부분은 특별한 사정이 없는 한 구 국세기본법 제81조의4 제2항에서 금지하는 재조사에 해당하고"

이 판결이 스스로 세운 법리로 증명함: same_items
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 세무조사결정처분을 한 사실" -/
  f1 : w.disposition = .auditDecision
  /-- [s14] 원문: "2012. 3. 21. 다시 원고에게" -/
  f2 : ∃ d, w.auditStart = some d ∧ 20120321 ≤ d
  /-- [s14] 원문: "이에 따라 세무조사를 실시한 사실" -/
  f3 : w.priorCollected = some true
  /-- [s14] 원문: "세무조사결정처분을 하고, 이에 따라 세무조사를 실시한 사실" -/
  f4 : w.priorFormalAudit = true
  /-- [s15] 원문: "2010 사업연도 법인세 부분" -/
  f5 : w.dispTax = .corp
  /-- [s14] 원문: "조사대상 세목을 ‘법인세 부분조사’로, 조사대상기간을 ‘2006. 1. 1.부터 2010. 12. 31.까지’로" -/
  f6 : (Tax.corp, 2010) ∈ w.priorScope
  /-- [s14] 원문: "조사대상 세목을 ‘법인제세 통합조사’로, 조사대상기간을 ‘2009. 1. 1.부터 2010. 12. 31.까지’로" -/
  f7 : (Tax.corp, 2010) ∈ w.laterScope
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.reauditRaised = none

theorem holding (w : World) (hf : Findings w) : AuditDecisionDefect w := by
  refine ⟨hf.f1, ?_, ⟨hf.f3, Or.inl hf.f4⟩, ?_, ?_⟩
  · obtain ⟨d, hd, h⟩ := hf.f2
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · exact Or.inl ⟨2010, by rw [hf.f5]; exact hf.f6, by rw [hf.f5]; exact hf.f7⟩
  · rintro ⟨l, hl, _⟩
    rw [hf.f8] at hl
    cases hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposition := .auditDecision
    dispTax := .corp
    auditStart := some 20120321
    priorCollected := some true
    priorFormalAudit := true
    priorScope := [(.corp, 2010)]
    laterScope := [(.corp, 2010)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2014Du12062
