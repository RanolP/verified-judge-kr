import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2015-08-27 선고 2012두16084 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-08-27_2012두16084.md` (sha256 `b4ce404d1d251294…`).
문장 대장: `docs/cit41/ledger/2012두16084.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2012Du16084

namespace I1

/-!
## 쟁점 2012두16084-1 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s17] 원문: "원심의 이러한 판단은 앞서 본 규정과 법리에 따른 것으로 볼 수 있고"

**미증명** (rule_gap): 다툼은 채권단 약정에 따른 처분 제한이 있는데도 거래소 종가를 시가로 볼 수 있는가다. 처분 제한이 종가를 배제하는 특별한 사정인지 가르는 조문·일반 법리를 옮기지 못했다. 거래량·거래정지만으로 증명하면 다툼을 건너뛴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "기존 채권을 출자전환하여" -/
  f1 : w.method = .debtSwap

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "거래량이 객관적 가치를 반영하지 못할 만큼 비정상적으로 적다고 볼 수 없고" -/
  a1 : ¬ w.thinlyTraded
  /-- [s16] 원문: "각 출자전환 당시에는 매매거래가 정지되지 아니하였고" -/
  a2 : ¬ w.tradingSuspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ClosingIsPresumptive w := by
  exact ⟨ha.a2, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .debtSwap
    thinlyTraded := False
    tradingSuspended := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2012Du16084
