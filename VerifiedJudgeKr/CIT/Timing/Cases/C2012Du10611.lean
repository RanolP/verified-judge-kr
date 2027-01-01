import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2014-03-13 선고 2012두10611 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2014-03-13_2012두10611.md` (sha256 `aedb3bd6109f416d…`).
문장 대장: `docs/cit40/ledger/2012두10611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2012Du10611

namespace I1

/-!
## 쟁점 2012두10611-1 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s16] 원문: "원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: rescission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 경정거부처분을 하고" -/
  f1 : w.disp = true
  /-- [s15] 원문: "2008. 7. 1.부터 2009. 3. 31.까지 3차에 걸쳐" -/
  f2 : ∃ d, w.cancelled = some d ∧ 20080701 ≤ d ∧ d ≤ 20090331
  /-- [s15] 원문: "작업진행률과 분양률을 적용하여 분양수입금액 등을 계산" -/
  f3 : w.item = .progress
  /-- [s15] 원문: "2008. 10. 30.과 2008. 12. 26. 관할 세무서장이던 삼성세무서장에게 1차 및 2차 계약 해제분을 반영하여 분양률을 재산정한 다음 2006사업연도 및 2007사업연도 법인세의 환급을 구하는 경정청구를 하였는데" -/
  f4 : ∃ s, w.yStart = some s ∧ s < 20081030
  /-- [s15] 원문: "분양계약이 수분양자의 분양계약조건 미이행 등으로 해제되어" -/
  f5 : w.cancelGround = some .breach
  /-- [s15] 원문: "이 사건 아파트 중 29세대(분양금액 합계 24,701,924,000원) 및 이 사건 상가 중 15개실(분양금액 합계 7,204,900,000원)에 대한 분양계약" -/
  f6 : w.cancelContract = some .presale

theorem holding (w : World) (hf : Findings w) : ¬ w.specialReason → StruckX w := by
  intro hx
  obtain ⟨d, hd, _⟩ := hf.f2
  obtain ⟨s, hs, hlt⟩ := hf.f4
  exact Or.inl ⟨hf.f1, Or.inr (.rescinded ⟨⟨d, hd⟩, .inl hf.f5, .inr ⟨s, hs, Nat.lt_trans hlt (by decide)⟩, _, hf.f6, .inl rfl⟩ hx)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .progress
    cancelled := some 20081001
    yStart := some 20060101
    cancelGround := some .breach
    cancelContract := some .presale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2012Du10611
