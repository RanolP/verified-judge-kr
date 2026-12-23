import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2010-05-13 선고 2007두26520 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-13_2007두26520.md` (sha256 `200e7bd7503d44a8…`).
문장 대장: `docs/pit96/ledger/2007두26520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2007Du26520

namespace I1

/-!
## 쟁점 2007두26520-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s22] 원문: "이 사건 처분이 적법하다고 본 결론에 있어서는 정당하고"

**미증명** (no_facts): 실지거래가액 과세가 Lawful이려면 신고 사유(법 제96조 제1항 제6호: FilingGround.filed00)가 있어야 하는데, (1) 원고가 증빙서류와 함께 신고했다는 구절(docsByFinalDeadline)이 없고, (2) 확정신고를 하지 않은 채 기한이 지났다는 점(final = .none)은 법리 문장(s20 "예정신고만을 한 상태에서 확정신고기한이 경과한 이상")에만 있고 인정사실 문장(s21)에는 없다. 거래 사유(DealGround)의 사실도 없다. 2000~2006년 시기이고 실지거래가액으로 예정신고했다는 점만 부분 증명했다(양도일이 없어 시기는 "제7837호로 개정되기 전의 것" 표기로 골랐다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2004. 1. 31. 실지거래가액에 의하여 양도소득과세표준 예정신고를 하고" -/
  f1 : w.prelim = .actual
  /-- [s21] 원문: "피고가 확인된 실지거래가액에 의하여 양도소득과세표준과 세액을 산정하여 한 이 사건 처분" -/
  f2 : w.assessed = .actual
  /-- [s21] 원문: "원고가 이 사건 체비지를 양도한 후" -/
  f3 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것)" -/
  f4 : w.lawBefore = some 7837
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "피고는 세무조사를 통해 원고가 실지거래가액을 사실과 달리 신고한 것을 밝혀내고" -/
  a1 : ¬ w.filingConfirmed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraD w ∧ FiledActual w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f5, hf.f4], by simp [LawLacks, Lacks, hf.f5, hf.f4], Or.inl hf.f3⟩
  exact ⟨⟨hS, by simp [LawHas, Has, hf.f5, hf.f4]⟩, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prelim := .actual
    assessed := .actual
    lawBefore := some 7837 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2007Du26520
