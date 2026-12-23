import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1983-12-27 선고 83누553 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-27_83누553.md` (sha256 `0471955409432b9d…`).
문장 대장: `docs/pit96/ledger/83누553.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C83Nu553

namespace I1

/-!
## 쟁점 83누553-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s17] 원문: "위와 같은 취지로 해석한 원심판단은 정당하고"

**미증명** (no_facts): 판결문에 과세관청이 쓴 기준(w.assessed)을 말하는 구절이 없고(원고의 상고이유가 '신고가 없으면 항상 기준시가'였다는 데서 짐작할 수 있을 뿐이다), 실지양도가액과 양도일 구절도 없다. 적용 법령의 개정 표기(법률 제3168호로 개정되기 전의 것)는 법령 문장(s10)에만 있어 인정사실의 출처로 쓰지 못했다. 법원이 인정한 것은 실지취득가액 10,672,000원뿐이어서 OldActualEra w ∧ Found w를 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 부동산을 평당 32,000원씩 도합 10,672,000원에 매수한 사실을 인정하고 있는바" -/
  f1 : w.acqPrice = some 10672000
  /-- [s20] 원문: "소외 이성규로부터" -/
  f2 : w.acquiredFrom = .individual
  /-- [s20] 원문: "이 사건 부동산" -/
  f3 : w.asset = .realty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqPrice := some 10672000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C83Nu553
