import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2008-11-13 선고 2007두23323 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-11-13_2007두23323.md` (sha256 `95dd190dd71c173c…`).
문장 대장: `docs/cit67/ledger/2007두23323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2007Du23323

namespace I1

/-!
## 쟁점 2007두23323-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s10] 원문: "횡령금 상당액의 자산이 사외유출되었다고 보기는 어렵다고 보여진다"

이 판결이 스스로 세운 법리로 증명함: manager_misappropriation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 회사의 자산 84억 원을 횡령하고" -/
  f1 : w.gain = some .misappropriated

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "경제적 이해관계가 사실상 일치하는 것으로 보기는 어려운 점" -/
  a1 : ¬ w.willIdentified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RecoveryPremised w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    gain := some .misappropriated }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2007Du23323
