import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2014-01-23 선고 2012두3446 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-01-23_2012두3446.md` (sha256 `ceb1a6e8eb461792…`).
문장 대장: `docs/pit20/ledger/2012두3446.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2012Du3446

namespace I1

/-!
## 쟁점 2012두3446-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s11] 원문: "‘계약의 위약 또는 해약으로 인하여 받는 위약금과 배상금’에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: litigation_settlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 소송상 화해’라 한다)가 이루어진 사실" -/
  f1 : w.origin = some .litigationSettlement

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "재산권에 관한 계약 위배 등과는 관계가 없는 분쟁 과정에서 성립한 이 사건 소송상 화해" -/
  a1 : ¬ w.rootedInPropertyContract

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ContractDamages w := by
  intro h
  rcases h.2.1 with h1 | h1
  · exact absurd (hf.f1.symm.trans h1.1) (by decide)
  · exact ha.a1 h1.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    origin := some .litigationSettlement }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2012Du3446
