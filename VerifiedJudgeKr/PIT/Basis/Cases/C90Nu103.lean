import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-06-12 선고 90누103 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-12_90누103.md` (sha256 `4021fd5b91568910…`).
문장 대장: `docs/pit96/ledger/90누103.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu103

namespace I1

/-!
## 쟁점 90누103-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준시가에 의하여 양도차익을 산정한 피고의 과세처분이 정당하다고 판단한 원심은 위 취지에 따른 것으로서 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 위 실지거래가액을 증명할 수 있는 증빙서류를 첨부하여 양도차익예정신고나 과세표준확정신고를 한 바 없다는 것이므로" -/
  f1 : w.docsByFinalDeadline = false
  /-- [s9] 원문: "기준시가에 의하여 양도차익을 산정한 피고의 과세처분" -/
  f2 : w.assessed = .standard
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lawAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeAsOf = none

theorem holding (w : World) (hf : Findings w) : ¬ FilingGround w := by
  intro g
  cases g with
  | docs _ _ hd _ => simp [hf.f1] at hd
  | filed94 _ h _ _ => simp [DecHas, Has, hf.f3, hf.f7, hf.f8] at h
  | filed96 h _ _ =>
    have h' := h.2.1
    simp [Dec1996, hf.f4, DecHas, Has, hf.f3, hf.f7, hf.f8] at h'
  | filed00 h _ _ =>
    have h' := h.2
    simp [LawHas, Has, hf.f3, hf.f5, hf.f6] at h'

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu103
