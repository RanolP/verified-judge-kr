import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2014-12-11 선고 2013므4591 (친생부인)

원문: precedent-kr `가사/대법원/대법원_2014-12-11_2013므4591.md` (sha256 `0d2ba2b1d4dadd6c…`).
문장 대장: `docs/parent847/ledger/2013므4591.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2013Meu4591

namespace I1

/-!
## 쟁점 2013므4591-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s31] 원문: "이 사건 소는 부적법하여 각하되어야 할 것으로서 이와 결론을 같이한 제1심판결은 타당하므로 원고 1의 항소를 기각하고"

**미증명** (no_facts): 원고 1이 망인과 재혼한 처(생모가 아닌 처)라는 사실을 직접 인정한 구절이 없다. 재혼한 처는 원고적격이 없다는 법리와 원고 1의 소가 부적법하다는 결론에서 거꾸로 추론될 뿐이다. 그 사실(w.plaintiff = some .laterWife)이 있으면 NoStanding w가 바로 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이러한 원심판결에는 친생부인의 소에 있어서의 원고적격에 관한 법리를 오해한 위법이 있다" -/
  f1 : w.suit = some .denial

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .denial }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013므4591-2 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s13] 원문: "망인의 사망을 안 날부터 2년이 경과한 후에 제기되었으므로 제척기간이 도과하여 부적법하다고 판단하였는바, 앞서 본 법리와 기록에 비추어 살펴보면 이러한 원심판단은 옳고"

**미증명** (no_facts): 망인이 사망한 날, 원고 2가 사망을 안 날, 소를 낸 날이 판결문에 하나도 적혀 있지 않다. "2년이 경과한 후에 제기되었다"는 다툰 점에 대한 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "거기에 친생부인의 소의 제척기간에 관한 법리오해의 위법이 없다" -/
  f1 : w.suit = some .denial
  /-- [s13] 원문: "망인의 직계비속인 원고 2의 이 사건 소" -/
  f2 : w.plaintiff = some .lineal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death := by
  simp [clockOf, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .denial
    plaintiff := some .lineal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Parentage.Cases.C2013Meu4591
