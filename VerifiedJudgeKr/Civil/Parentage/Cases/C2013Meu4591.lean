import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2014-12-11 선고 2013므4591 (친생부인)

원문: precedent-kr `가사/대법원/대법원_2014-12-11_2013므4591.md` (sha256 `0d2ba2b1d4dadd6c…`).
원심: 수원지방법원 2013-09-05 선고 2013르916, precedent-kr `가사/하급심/수원지방법원_2013-09-05_2013르916.md` (sha256 `c97f32fb7a4f5b2d…`).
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

이 판결이 스스로 세운 법리로 증명함: mother_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이러한 원심판결에는 친생부인의 소에 있어서의 원고적격에 관한 법리를 오해한 위법이 있다" -/
  f1 : w.suit = some .denial
  /-- [원심 수원지방법원 2013-09-05 선고 2013르916 · a57] 원문: "원고 1은 망인과 「재혼한 처」로서"
  상급심에서 파기·배척되지 않음: 대법원은 재혼한 처에게 원고적격이 있다는 법률 판단만 파기했고(s28), 원고 1이 재혼한 처라는 것은 상고이유(s16)도 전제로 했으며 대법원도 그 전제로 자판했다. 재혼한 처는 생모와 구별해 쓴 말이다(a45). 망인은 1955. 6. 5. 소외 2와 이혼하고 1956. 6. 7. 원고 1과 혼인했으며(a19), 피고는 1953. 11. 12. 태어났고 모로 소외 2가 적혀 있다(a17). -/
  f2 : w.plaintiff = some .laterWife

theorem holding (w : World) (hf : Findings w) : NoStanding w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .denial
    plaintiff := some .laterWife }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013므4591-2 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s13] 원문: "망인의 사망을 안 날부터 2년이 경과한 후에 제기되었으므로 제척기간이 도과하여 부적법하다고 판단하였는바, 앞서 본 법리와 기록에 비추어 살펴보면 이러한 원심판단은 옳고"

**미증명** (no_facts): 원고 2가 망인의 사망을 안 날을 인정한 구절이 대법원과 원심 판결문에 없다. 원심에는 사망일(2006. 10. 19.)과 제소일(2012. 10. 22.)만 있다. "2년이 경과한 후에 제기되었다"는 다툰 점에 대한 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "거기에 친생부인의 소의 제척기간에 관한 법리오해의 위법이 없다" -/
  f1 : w.suit = some .denial
  /-- [s13] 원문: "망인의 직계비속인 원고 2의 이 사건 소" -/
  f2 : w.plaintiff = some .lineal
  /-- [원심 수원지방법원 2013-09-05 선고 2013르916 · a20] 원문: "망인은 2006. 10. 19. 사망하였다"
  상급심에서 파기·배척되지 않음: 사망일·제소일은 상고이유로 다투어지지 않았고, 대법원은 원고 2에 관한 원심 판단을 수긍했다. -/
  f3 : w.eventOn = some 20061019
  /-- [원심 수원지방법원 2013-09-05 선고 2013르916 · a24] 원문: "2012. 10. 22. 다시 이 사건 소송을 제기하였다"
  상급심에서 파기·배척되지 않음: 사망일·제소일은 상고이유로 다투어지지 않았고, 대법원은 원고 2에 관한 원심 판단을 수긍했다. -/
  f4 : w.filedFrom = some 20121022 ∧ w.filedBy = some 20121022

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death ∧ ∃ e f, w.eventOn = some e ∧ w.filedFrom = some f ∧ dayNum (deathLimit e f) + 14 ≤ dayNum f := by
  exact ⟨by simp [clockOf, hf.f1, hf.f2], 20061019, 20121022, hf.f3, hf.f4.1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .denial
    plaintiff := some .lineal
    eventOn := some 20061019
    filedFrom := some 20121022
    filedBy := some 20121022 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Parentage.Cases.C2013Meu4591
