import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1985-04-09 선고 84누676 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-04-09_84누676.md` (sha256 `594a4098fdc322e1…`).
문장 대장: `docs/metro13/ledger/84누676.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu676

namespace I1

/-!
## 쟁점 84누676-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "당해 대도시외의 대도시로부터 당해 대도시내로의 전입도 달리 취급할 이유가 없다 하겠으므로 이를 포함한다고 새겨야 할 것이다."

**미증명** (no_facts): 판결문에 중과된 부동산등기에 관한 사실(등기일·취득일·소재지·용도)이 하나도 없다. 법원은 분사무소가 서울에서 부산으로 옮겨 온 것이 제138조 제1항 제3호의 '대도시내로의 전입'에 해당하는지만 판단했다. 그 전입 요건(TriggerMet)도 부산이 대도시라는 것(InMetro w .busan)과 서울에서 부산으로의 경로(RouteOk)가 납세의무 성립일(등기일)로 버전을 골라야 나오는데 등기일이 없어 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s20] 원문: "위 법제138조 제1항 제3호가 정하는 대도시내로의 전입" -/
  f4 : w.basis = .metroCorp
  /-- [s20] 원문: "위 법제138조 제1항 제3호가 정하는 대도시내로의 전입" -/
  f5 : w.tax = .registration
  /-- [s10] 원문: "다시 1976.11.15 부산직할시 중구 대교로 2가 72로 분사무소를 이전하여" -/
  f6 : w.eventKind = .relocation
  /-- [s10] 원문: "서울특별시 중구 양동 282로 변경하고 다시 1976.11.15 부산직할시 중구 대교로 2가 72로 분사무소를 이전하여" -/
  f7 : w.fromPlace = some .seoul
  /-- [s10] 원문: "다시 1976.11.15 부산직할시 중구 대교로 2가 72로 분사무소를 이전하여" -/
  f8 : w.eventPlace = some .busan
  /-- [s10] 원문: "다시 1976.11.15 부산직할시 중구 대교로 2가 72로 분사무소를 이전하여" -/
  f9 : w.moved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .relocation
    fromPlace := some .seoul
    eventPlace := some .busan
    moved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu676
