import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2015-04-23 선고 2011다109388 (구상금)

원문: precedent-kr `민사/대법원/대법원_2015-04-23_2011다109388.md` (sha256 `fd65da20a2fe964f…`).
문장 대장: `docs/rehab152/ledger/2011다109388.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2011Da109388

namespace I1

/-!
## 쟁점 2011다109388-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s13] 원문: "이 사건 구상금채권은 채무자회생법 제181조 제1항의 개시 후 기타채권이 아니라 회생채권에 해당하고"

이 판결이 스스로 세운 법리로 증명함: guaranty_reimburse, main_cause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 피고에 대한 회생절차개시 후에 회생채권자인 대한주택보증에 대하여 연대보증채무를 이행함으로써 이 사건 구상금채권을 취득하였더라도" -/
  f1 : w.cause = some .guaranty
  /-- [s13] 원문: "원고, 피고 사이의 이 사건 보증채무약정의 체결 및 이에 기한 대한주택보증의 하자보수보증서 발급, 피고가 시공한 아파트의 준공 등 이 사건 구상금채권의 주요한 발생원인이 모두 피고에 대한 회생절차개시 이전에 있었으므로" -/
  f2 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.causeOn = none

theorem holding (w : World) (hf : Findings w) : Rehab118 w := by
  simp [Rehab118, CauseBefore, hf.f1, hf.f3, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .guaranty
    causeBefore := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2011Da109388
