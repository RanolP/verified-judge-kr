import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2025-03-13 선고 2024두54935 (부가가치세등부과처분취소[가산세에 대하여 적용되어야 할 부과제척기간이 다투어진 사건])

원문: precedent-kr `세무/대법원/대법원_2025-03-13_2024두54935.md` (sha256 `ec998b789a35e4ba…`).
문장 대장: `docs/nts47/ledger/2024두54935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2024Du54935

namespace I2

/-!
## 쟁점 2024두54935-2 — 검증용(사후 검증)

법원의 결론: 적법
[s13] 원문: "부정행위의 판단 기준에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (other): 수긍된 원심 평가(s12)는 "원고의 행위가 부정행위에 해당한다"로 결론 자체다. 징수를 곤란하게 하는 적극적 행위와 조세포탈 목적을 따로 판단한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "대리징수계약서를 소급하여 작성하고 국외 오픈마켓의 판매자 및 수취계좌 명의를 해외관계법인으로 변경한 것" -/
  f1 : w.nomineeUse = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nomineeUse := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2024두54935-3 — 검증용(사후 검증)

법원의 결론: 적법
[s18] 원문: "가산세의 부과제척기간에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (no_facts): 본세를 포탈하려는 부정행위로 본세에 10년 제척기간이 적용되었다는 단정 문장이 없다. s17은 "적용되었다면"이라는 가정형이고, s12·s13은 "부정행위"만 말해 본세 포탈(전제 baseFraud)까지 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "부당과소신고가산세" -/
  f1 : w.kind = some .underReport

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2024Du54935
