import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-11-27 선고 84누407 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-11-27_84누407.md` (sha256 `f7a49034ca8c0f13…`).
문장 대장: `docs/pit96/ledger/84누407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu407

namespace I1

/-!
## 쟁점 84누407-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "원판시가 이 사건 토지의 실지취득가액을 알수 없는 경우로 보았음은 실지거래가액에 관한 법리를 오해하고 또 채증법칙을 위배하여 사실을 단정한 위법을 범하였다 할 것이니"

**미증명** (no_facts): 판결문은 이 사건 토지의 취득(교환) 쪽만 다룬다. 이 사건 토지를 언제 얼마에 양도했는지(실지양도가액), 과세관청이 양도가액을 무엇으로 산정했는지 말하는 구절이 없다. 1982년까지 양도분의 실지거래가액 과세가 Lawful이려면 Found w(양쪽 실지거래가액)가 있어야 하는데 w.transferPrice를 세울 수 없다. 실지거래가액 원칙 시기이고 실지취득가액이 확인된다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법 (1980.12.13법 제3271호 개정되기 전의 소득법) 제23조 제4항" -/
  f2 : w.lawBefore = some 3271
  /-- [s9] 원문: "이 사건 토지의 실지취득가액은그 감정가액인 금 46,602,000원에다가 위 차액인 금 1,992,000원 중 교환받은 토지가액에 비례한 금 1,357,935원(1,992,000 X 46,602,000/68,362,000)을 보탠 액이라고 봄이 상당하다" -/
  f3 : w.acqPrice = some 47959935
  /-- [s8] 원문: "학교법인인 소외 만대학원으로부터" -/
  f4 : w.acquiredFrom = .corporation
  /-- [s8] 원문: "이 사건 토지등 4필지 임야 3,609평방미터" -/
  f5 : w.asset = .realty
  /-- [s7] 원문: "피고가 이 사건 토지의 위 감정가액을 실지취득가액으로 보아서 산출 부과한 이 사건 과세처분" -/
  f6 : w.assessed ≠ .standard

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Law1975 w ∧ ∃ a, w.acqPrice = some a := by
  refine ⟨?_, ?_, ⟨_, hf.f3⟩⟩ <;> simp [OldActualEra, Law1975, LawLacks, Lacks, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3271
    acqPrice := some 47959935
    acquiredFrom := .corporation
    assessed := .actual }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu407
