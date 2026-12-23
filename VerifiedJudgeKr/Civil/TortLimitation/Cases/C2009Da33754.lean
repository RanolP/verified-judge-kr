import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2012-04-13 선고 2009다33754 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-04-13_2009다33754.md` (sha256 `5094a9ea46227498…`).
문장 대장: `docs/tort766/ledger/2009다33754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da33754

namespace I1

/-!
## 쟁점 2009다33754-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s12] 원문: "이 사건 불법행위일인 위 1977. 10. 12.부터 소멸시효가 진행한다고 볼 수 없다"

**미증명** (rule_gap): 대법원은 납북상태가 이어지는 동안은 권리행사가 객관적으로 불가능하여 민법 제166조 제1항에 따라 시효가 진행하지 않는다고 보았다. 규칙은 '권리를 행사할 수 있는 때'(법률상·객관적 장애에 따른 기산점 지연)를 담고 있지 않다(rules_notes '규칙이 다루지 않는 것'). 대법원은 소외 2가 1977. 10. 12. 알았는지도 '알았다고 하더라도'라고만 하여 판단 전제로 받을 수 없고, 소 제기일을 말하는 구절도 없다. 사건은 환송되어 시효 완성 여부의 최종 결론도 나지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고를 상대로 그로 인한 국가배상청구권을 행사하는 것" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "피고 소속 군무원 소외 1" -/
  f2 : w.debtor = .state

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다33754-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s17] 원문: "원심의 이러한 판단은 수긍할 수 있고"

**미증명** (no_facts): 판결문에 원고들이 권리를 행사한 날(소 제기일)을 말하는 구절이 없다. Lapsed는 시효기간이 지난 뒤의 권리행사를 요건으로 하므로 증명할 수 없다. 안 날부터 3년이 1980. 10. 14. 현재 지났다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고들 고유의 국가배상청구권" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "피고 소속 군무원 소외 1" -/
  f2 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고 1이 1977. 10. 13.경에 이 사건 불법행위로 인한 손해 및 가해자를 알았다고 인정한 다음" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19771013
  /-- [s19] 원문: "피고가 원고들의 채권행사를 곤란하게 하거나 그러한 조치가 불필요하다고 믿게 하는 행동을 하였다고 볼 증거는 없으며" -/
  a2 : ¬ w.obstructed
  /-- [s19] 원문: "원고들이 위 1980. 10. 14. 소멸시효기간이 도과할 때까지 객관적으로 그 권리를 행사할 수 없는 장애사유가 있었다고 보기도 어렵다" -/
  a3 : ∀ d, d ≤ 19801014 → ¬ w.barLiftedOn d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortRunOut w 19801014 := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact ⟨hf.f1, k, hk, addYears_lt_of_le hle (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    knewOn := fun d => d = 19771013 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19771013, rfl, by decide⟩, fun h => h, fun _ _ h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2009Da33754
