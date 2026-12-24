import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1990-10-16 선고 90누1472 (행정처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1990-10-16_90누1472.md` (sha256 `02ab605942f13b88…`).
문장 대장: `docs/cit67/ledger/90누1472.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C90Nu1472

namespace I1

/-!
## 쟁점 90누1472-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s8] 원문: "원고에게 상여금으로 지급된 것으로 소득처분한 것은 적법하다고 판단하고 있는바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "매출하고도 장부에 기재하지 아니하여 매출을 누락시킨 것" -/
  f1 : w.booking = some .omittedSales
  /-- [s8] 원문: "공동대표이사로 취임한 후" -/
  f2 : w.position = some .registeredRep
  /-- [s8] 원문: "상여금으로 지급된 것으로 소득처분" -/
  f3 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "그 귀속이 불분명하다 하여" -/
  a1 : w.unattributed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Chargeable w := by
  refine Or.inr ⟨?_, Or.inl ⟨hf.f3, Or.inr ⟨ha.a1, Or.inl hf.f2⟩⟩⟩
  simp [Outflowed, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .omittedSales
    position := some .registeredRep
    disposed := some .bonus
    unattributed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C90Nu1472
