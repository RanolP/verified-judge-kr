import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-01-12 선고 2021다201184 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2023-01-12_2021다201184.md` (sha256 `4944dcacc0cc473e…`).
문장 대장: `docs/tort766/ledger/2021다201184.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da201184

namespace I2

/-!
## 쟁점 2021다201184-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s24] 원문: "소멸시효가 완성되지 않았다고 보는 것이 타당하다"

**미증명** (rule_gap): 법원은 (1) 긴급조치 관련 사건이 과거사정리법상 중대한 인권침해사건이어서 장기시효가 적용되지 않고, (2) 3년 단기시효는 민법 제166조 제1항의 '권리를 행사할 수 있는 때'가 와야 진행하는데 소 제기 때까지 권리를 행사할 수 없는 장애사유가 있었으므로 시효가 완성되지 않았다고 했다. (2)의 법리(2009다33754: 단기시효 기산에 제166조 제1항 적용)는 규칙에 없다(rules_notes '규칙이 다루지 않는 것'). ¬ ShortLapsed w에는 '안 날'(knewOn)에 관한 판단이 필요한데 법원은 안 날을 정하지 않았다. (1)도 이 소는 위헌결정(2018. 8. 30.) 뒤에 제기되어 pendingAtUnconst가 아니고, '단기소멸시효만이 문제 된다'는 구절은 LongExcluded 결론 자체여서 unconstApplies 판단 전제로 받지 않았다(결정 뒤 제기된 소에 효력이 미친다는 규칙이 없다). 장애사유 판단(barLiftedOn)과 소 제기일로 DefenseBarred w(신의칙 위반)를 형식상 닫을 수는 있으나, 법원은 권리남용이 아니라 시효가 진행하지 않아 완성되지 않았다고 판단한 것이어서 법원이 하지 않은 판단을 결론으로 증명하지 않았다. 원심이 든 '1974. 8. 8.경에는 손해 및 가해자를 인식할 수 있었다'(s13)는 대법원이 파기한 판단이어서 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2019. 5. 10. 국가배상을 구하는 이 사건 소를 제기하였다" -/
  f1 : w.claimDate = some 20190510
  /-- [s12] 원문: "긴급조치 제1호 및 제4호에 근거한 수사 등이 불법행위에 해당한다고 주장하면서 2019. 5. 10. 국가배상을 구하는 이 사건 소를 제기하였다" -/
  f2 : w.basis = .tort
  /-- [s12] 원문: "국가배상을 구하는 이 사건 소를 제기하였다" -/
  f3 : w.debtor ≠ .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "긴급조치 제1호, 제4호의 발령·유지에서 적용·집행에 이르는 일련의 불법행위로 인한 기본권침해 관련 사건은 과거사정리법상 ‘중대한 인권침해 사건’에 해당하므로" -/
  a1 : w.pastHistory34
  /-- [s24] 원문: "이 사건 소 제기 당시까지도 원고가 피고를 상대로 긴급조치 제1호, 제4호에 기한 일련의 국가작용으로 인한 불법행위로 발생한 권리를 행사할 수 없는 장애사유가 있어" -/
  a2 : ∃ c, w.claimDate = some c ∧ w.barLiftedOn c

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20190510
    debtor := .state
    pastHistory34 := True
    barLiftedOn := fun d => d = 20190510 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2021Da201184
