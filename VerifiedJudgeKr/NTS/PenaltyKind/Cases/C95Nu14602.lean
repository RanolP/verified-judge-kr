import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1997-05-16 선고 95누14602 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-16_95누14602.md` (sha256 `e6c5aff422e1b312…`).
문장 대장: `docs/nts47/ledger/95누14602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C95Nu14602

namespace I2

/-!
## 쟁점 95누14602-2 — hold-out(사후 검증)

법원의 결론: 적법
[s14] 원문: "41,587,371원으로 인정한 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "과세표준확정신고의무 해태" -/
  f1 : w.filing = .missed
  /-- [s14] 원문: "산출세액 금 415,873,716원" -/
  f2 : w.computedTax = some 415873716
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제121조" -/
  f3 : w.incomeTaxActBefore = some 4803

theorem holding (w : World) (hf : Findings w) : NoFilingAmount w 41587371 := by
  exact ⟨⟨_, hf.f3, by decide⟩, hf.f1, _, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filing := .missed
    computedTax := some 415873716
    incomeTaxActBefore := some 4803 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C95Nu14602
