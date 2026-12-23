import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2023-06-29 선고 2021도17733 (교통사고처리특례법위반(치상)·도로교통법위반(무면허운전)[운전면허 취소사실을 알지 못하고 사다리차를 운전하던 중, 전방주시의무를 위반한 과실로 교통사고를 일으켜 피해차량 탑승자들에게 상해를 입힌 사건])

원문: precedent-kr `형사/대법원/대법원_2023-06-29_2021도17733.md` (sha256 `e624279960cf2a50…`).
문장 대장: `docs/traffic3/ledger/2021도17733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2021Do17733

namespace I1

/-!
## 쟁점 2021도17733-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s12] 원문: "「교통사고처리 특례법」위반(치상)죄의 소추조건에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 판결문은 법리(단서 제7호는 유효한 면허가 없음을 알면서 운전한 경우만 뜻한다)와 원심의 결론(무면허운전 무죄, 치상 공소기각)만 적는다. 피고인의 면허 상태, 면허 없음을 알았는지, 공소장이 든 단서 사유, 피고인이 운전했는지, 처벌불원 의사나 보험 가입을 말하는 인정사실 구절이 없다(사건명의 설명 문구는 문장 대장에 없고 출처가 될 수 없다). 원심의 '범죄의 증명이 없다'는 무면허운전죄에 관한 것이고 knewUnlicensed = false로 옮길 구절이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "「교통사고처리 특례법」위반(치상) 부분에 대하여는 공소를 기각한 제1심판결을 그대로 유지하였다" -/
  f1 : w.charge = .injury

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2021Do17733
