import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2002-04-12 선고 2000두5944 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-12_2000두5944.md` (sha256 `6d4c41db3294df80…`).
문장 대장: `docs/pit96/ledger/2000두5944.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2000Du5944

namespace I2

/-!
## 쟁점 2000두5944-2 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s12] 원문: "과세관청이 기준시가주의 원칙에 의하여 이 사건 토지의 양도차익을 산정한 조치는 적법하다고 한 원심의 판단은 정당하고"

**미증명** (no_facts): 기준시가 과세가 Lawful이려면 신고 사유가 없어야 한다(¬ FilingGround w). 판결문은 예정신고를 기준시가로 했다고만 하고, 과세표준 확정신고의 내용(w.final)과 확정신고기한까지 증빙서류를 냈는지(w.docsByFinalDeadline), 신고·증빙으로 실지거래가액이 확인되는지를 말하는 구절이 없다(s18·s19·s21은 가산세에 관한 법리와 판단이고 확정신고를 하지 않았다고 직접 인정하지 않는다). 기준시가 원칙 시기이고 법인 등과의 거래 사유가 없으며 예정신고가 실지거래가액 신고가 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "과세관청이 기준시가주의 원칙에 의하여 이 사건 토지의 양도차익을 산정한 조치" -/
  f1 : w.assessed = .standard
  /-- [s12] 원문: "이 사건 토지의 취득가액 및 양도가액" -/
  f2 : w.asset = .realty
  /-- [s12] 원문: "원고가 자산양도차익예정신고 당시 이 사건 토지의 취득가액 및 양도가액을 모두 기준시가로 신고한 것이 명백하고" -/
  f3 : w.prelim = .standard
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제2항(현행 제95조 제1항 참조), 제4항 제1호" -/
  f4 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1995. 12. 30. 대통령령 제14860호로 개정된 것) 제166조 제4항 제3호" -/
  f5 : w.decreeAsOf = some 14860
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ ¬ PublicGround w ∧ w.prelim ≠ .actual := by
  refine ⟨⟨by simp [LawHas, Has, hf.f6, hf.f4], by simp [LawLacks, Lacks, hf.f6, hf.f4], Or.inl hf.f2⟩, ?_, by simp [hf.f3]⟩
  intro h
  have h2 := h.2.1
  simp [DecLacks, Lacks, hf.f6, hf.f5, hf.f7] at h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prelim := .standard
    lawBefore := some 4803
    decreeAsOf := some 14860 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C2000Du5944
