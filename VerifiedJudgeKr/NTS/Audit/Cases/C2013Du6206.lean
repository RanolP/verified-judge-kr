import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2015-09-10 선고 2013두6206 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-10_2013두6206.md` (sha256 `e66991b0e5abaa46…`).
문장 대장: `docs/nts81/ledger/2013두6206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2013Du6206

namespace I3

/-!
## 쟁점 2013두6206-3 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s30] 원문: "이 사건 법인세 부과처분은 위법한 재조사에 기초하여 이루어진 것으로서"

이 판결이 스스로 세운 법리로 증명함: same_items
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "2005. 12. 7.부터 2006. 1. 5.까지" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20051207 ≤ d
  /-- [s29] 원문: "2000 사업연도의 임대료 수입누락, 계열사 선급금 과다지급 등의 사유로" -/
  f2 : w.priorCollected = some true
  /-- [s29] 원문: "정기 세무조사를 실시한 후" -/
  f3 : w.priorFormalAudit = true
  /-- [s29] 원문: "이 사건 세무조사를 실시한 후" -/
  f4 : w.laterFormalAudit = true
  /-- [s29] 원문: "그 결과에 기초하여 이 사건 법인세 부과처분을 한 사실" -/
  f5 : w.basedOnAudit = true
  /-- [s29] 원문: "이 사건 법인세 부과처분" -/
  f6 : w.dispTax = .corp
  /-- [s29] 원문: "2000 사업연도 법인세 약 122억 4천3백만 원을 부과할 예정임을 고지한 사실" -/
  f7 : (Tax.corp, 2000) ∈ w.priorScope
  /-- [s29] 원문: "조사대상 세목을 ‘법인세 등’으로, 조사대상기간을 ‘2000 사업연도’로" -/
  f8 : (Tax.corp, 2000) ∈ w.laterScope
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.reauditRaised = none

theorem holding (w : World) (hf : Findings w) : ReauditDefect w := by
  refine ⟨⟨?_, ⟨hf.f2, Or.inl hf.f3⟩, ?_, ?_⟩, Or.inl hf.f4, hf.f5⟩
  · obtain ⟨d, hd, h⟩ := hf.f1
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · exact Or.inl ⟨2000, by rw [hf.f6]; exact hf.f7, by rw [hf.f6]; exact hf.f8⟩
  · rintro ⟨l, hl, _⟩
    rw [hf.f9] at hl
    cases hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .corp
    auditStart := some 20051207
    priorCollected := some true
    priorFormalAudit := true
    laterFormalAudit := true
    basedOnAudit := true
    priorScope := [(.corp, 2000)]
    laterScope := [(.corp, 2000)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS81.Cases.C2013Du6206
