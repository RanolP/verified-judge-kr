import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2013-03-28 선고 2010두20805 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-03-28_2010두20805.md` (sha256 `43c9532a9d2de5af…`).
문장 대장: `docs/cit67/ledger/2010두20805.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2010Du20805

namespace I1

/-!
## 쟁점 2010두20805-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s12] 원문: "원고의 주장은 배척될 것이 분명하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고의 매출누락액으로서 사외유출되었다고 전제" -/
  f1 : w.booking = some .omittedSales
  /-- [s11] 원문: "원고의 대표자인 소외 2" -/
  f2 : w.position = some .registeredRep
  /-- [s17] 원문: "대표자 상여처분의 취소를 구하는" -/
  f3 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고의 매출누락액이 소외 1에게 귀속되었음이 분명하다는 사실이 인정되기 어려워" -/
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

end VJK.CIT.Disposition.Cases.C2010Du20805
