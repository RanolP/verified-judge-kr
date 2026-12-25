import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1999-06-22 선고 99두165 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-06-22_99두165.md` (sha256 `ef55422131f5a682…`).
문장 대장: `docs/pit98/ledger/99두165.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C99Du165

namespace I1

/-!
## 쟁점 99두165-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s20] 원문: "이 사건 토지의 양도시기는 원고와 소외 2 사이의 1985. 5. 1. 자 매매계약에 따라 그 매매대금이 청산된 1985. 5. 31.이라고 보아야 할 것"

이 판결이 스스로 세운 법리로 증명함: buyer_borne_tax
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1992. 12. 8. 법률 제4520호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4520
  /-- [m1] 원문: "구 소득세법시행령(1991. 12. 31. 대통령령 제13540호로 개정되기 전의 것) 제53조 제1항" -/
  f2 : w.decreeBefore = some 13540
  /-- [s14] 원문: "원고가 이 사건 토지를 소유권이전등기 접수일인 1991. 12. 28. 양도한 것으로 보고" -/
  f4 : w.premise = some (.on 19911228)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 토지의 양도시기는 원고와 소외 2 사이의 1985. 5. 1. 자 매매계약에 따라 그 매매대금이 청산된 1985. 5. 31.이라고 보아야 할 것" -/
  a1 : w.paid = some 19850531

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  exact (Timing.payment 19850531 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) ha.a1).unlawful hf.f4 (by simp [Premise.Fits])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4520
    decreeBefore := some 13540
    paid := some 19850531
    premise := some (.on 19911228) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C99Du165
