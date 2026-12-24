import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2012-08-17 선고 2009두14965 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-08-17_2009두14965.md` (sha256 `dd652aa18f416594…`).
문장 대장: `docs/cit34/ledger/2009두14965.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2009Du14965

namespace I1

/-!
## 쟁점 2009두14965-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s15] 원문: "대손충당금의 한도에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: limit_choice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "금융기관은 결산시 채권잔액의 2%에" -/
  f1 : w.financial = true
  /-- [s12] 원문: "국가 등에 대한 채권을 제외한 채권만을 대상으로 금융감독위원회 기준에 따라 산정한 한도액을 초과하는 금액을 손금불산입" -/
  f2 : w.officeBoundToBookingMethod = true

theorem holding (w : World) (hf : Findings w) : LimitComputationDefective w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    financial := true
    officeBoundToBookingMethod := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2009Du14965
