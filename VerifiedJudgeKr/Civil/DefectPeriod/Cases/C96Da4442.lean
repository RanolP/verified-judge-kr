import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1996-09-20 선고 96다4442 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1996-09-20_96다4442.md` (sha256 `bcf59ec408082b0d…`).
문장 대장: `docs/sale573/ledger/96다4442.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C96Da4442

namespace I1

/-!
## 쟁점 96다4442-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s12] 원문: "담보책임의 존속기간을 1년으로 단축하기로 하는 취지로는 볼 수 없는 것이고"

이 판결이 스스로 세운 법리로 증명함: clause_bond
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고 1과 위 소외 1 사이의 공사계약서(갑 제2호증)" -/
  f1 : w.basis = some .work
  /-- [s12] 원문: "시공자는 하자보수를 위하여 준공일로부터 1년간 공사금의 2/100 이상 금액에 대한 하자이행보증증서를 제출하도록 되어 있으나" -/
  f2 : w.clause = some (.bond 12)

theorem holding (w : World) (hf : Findings w) : ¬ ClauseLapsed w := by
  exact not_clauseLapsed_of_clause w (.bond 12) hf.f2 (by simp)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    clause := some (.bond 12) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C96Da4442
