import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1998-04-10 선고 98두908 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-04-10_98두908.md` (sha256 `fe7d0c350c4d72bc…`).
문장 대장: `docs/pit96/ledger/98두908.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du908

namespace I1

/-!
## 쟁점 98두908-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "원고는 양도차익 예정신고나 과세표준 확정신고를 하지 아니하였으므로 피고가 기준시가를 적용하여 양도차익을 산정한 것은 적법하고"

**미증명** (no_facts): (1) 양도일·자산·실지거래가액은 '원고의 주장 자체에 의하더라도'라는 가정 아래 적힌 원고 주장(1992. 8. 5. 양도, 6억 3천만 원 등)뿐이고 법원이 인정한 사실이 아니다. 양도일을 전제로 둘 수 없고, 판결문에 날짜가 적혀 있어 '양도일 표기 없음'도 둘 수 없으므로 시기(StdEra w)를 세우지 못한다. (2) 규칙상 1993년까지는 신고가 없어도 확정신고기한까지 증빙서류를 냈으면 신고 사유가 된다(90누5429). 증빙서류를 내지 않았다는 구절이 없어 ¬ FilingGround w도 끌어낼 수 없다. (3) 세액 한도(¬ CeilingExceeded w)는 법원이 원고 주장 금액으로 가정해 판단했을 뿐 실지거래가액을 인정하지 않았다. 신고가 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 양도차익 예정신고나 과세표준 확정신고를 하지 아니하였으므로" -/
  f1 : w.prelim = .none
  /-- [s9] 원문: "원고는 양도차익 예정신고나 과세표준 확정신고를 하지 아니하였으므로" -/
  f2 : w.final = .none
  /-- [s9] 원문: "피고가 기준시가를 적용하여 양도차익을 산정한 것" -/
  f3 : w.assessed = .standard
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f4 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f5 : w.decreeBefore = some 14083
  /-- [s9] 원문: "기준시가에 의한 산출세액 금 148,880,976원" -/
  f6 : w.standardTax = some 148880976
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoFiling w ∧ ¬ FiledActual w ∧ ¬ EffectiveActualFiling w := by
  refine ⟨⟨hf.f1, hf.f2⟩, ?_, ?_⟩
  · intro h
    cases h with
    | inl h => simp [hf.f1] at h
    | inr h => simp [hf.f2] at h
  · intro h
    cases h with
    | inl h => simp [hf.f2] at h
    | inr h => have h1 := h.1; simp [hf.f1] at h1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 14083
    standardTax := some 148880976 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C98Du908
