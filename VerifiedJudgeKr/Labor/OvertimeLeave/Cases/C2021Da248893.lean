import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-09-11 선고 2021다248893 (임금)

원문: precedent-kr `민사/대법원/대법원_2025-09-11_2021다248893.md` (sha256 `0aa25b42022a6e57…`).
문장 대장: `docs/overt56/ledger/2021다248893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2021Da248893

namespace I1

/-!
## 쟁점 2021다248893-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s65] 원문: "소정근로일수에 미치지 못하는 근무일수의 출근을 요구하는 출근율 조건이나 재직조건이 부가되어 있더라도 소정근로의 대가로서 정기적, 일률적으로 지급하는 통상임금에 해당한다"

**미증명** (no_facts): 기본급 등에 연동한 금액을 일정 주기로 나누어 지급한다는 말이 이 사건에 관해서는 결론 문장(s65)에만 있어 지급 비율과 지급 주기를 옮기지 않았다(인정사실에 있는 같은 설명은 마포구 사건의 것이다). 지급 대상이 근로자 전부라는 구절이 없고, 출근율로 정한 조건은 일수로 옮길 수 없다. 새 법리가 적용되는 병행사건이라는 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "환송 후 원심은 2021. 6. 17. 이 사건 상여금 전부가 통상임금에 해당한다는 이유로 원고의 청구를 전부 인용하여" -/
  f2 : w.parallel = some true
  /-- [s57] 원문: "지급대상은 지급일 현재 재직 중인 자에 한한다" -/
  f3 : w.employedCond = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    parallel := some true
    employedCond := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2021Da248893
