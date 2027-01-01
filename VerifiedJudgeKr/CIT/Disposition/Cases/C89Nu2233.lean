import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1990-10-10 선고 89누2233 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-10_89누2233.md` (sha256 `ba18a5fed78bec20…`).
문장 대장: `docs/cit67/ledger/89누2233.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C89Nu2233

namespace I1

/-!
## 쟁점 89누2233-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s10] 원문: "피고가 위 금 125,000,000원을 소외회사의 원고에 대한 상여로 보고 한 이 사건 과세처분은 정당하다고 판단하였는 바"

이 판결이 스스로 세운 법리로 증명함: recovery_irrelevant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외회사의 이사로 있던 원고" -/
  f1 : w.position = some .officer
  /-- [s10] 원문: "원고에게 반환하여 원고가 이를 사용한 사실" -/
  f2 : w.gain = some .personalUse
  /-- [s10] 원문: "원고에 대한 상여(근로소득)로 처분" -/
  f3 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 사외유출된 돈의 실질적 귀속자가 원고이고" -/
  a1 : w.attributee = some .officer

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.fundUse ≠ some .companyDebt → Chargeable w ∧ ¬ DeemingBarred w := by
  refine fun hd => ⟨Or.inr ⟨?_, Or.inl ⟨hf.f3, Or.inl ⟨?_, ?_⟩⟩⟩, ?_⟩
  · simp [Outflowed, Insider, hf.f1, hf.f2]
  · simp [Insider, hf.f1]
  · simp [Received, hf.f2]
  · simp [DeemingBarred, ha.a1, hd]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .officer
    gain := some .personalUse
    disposed := some .bonus
    attributee := some .officer }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C89Nu2233
