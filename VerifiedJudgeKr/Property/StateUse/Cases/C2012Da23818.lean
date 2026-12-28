import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2013-03-14 선고 2012다23818 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2013-03-14_2012다23818.md` (sha256 `52505b152b19cdb8…`).
문장 대장: `docs/stateprop72/ledger/2012다23818.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Da23818

namespace I1

/-!
## 쟁점 2012다23818-1 — 보정용

법원의 결론: 재산가액을 평가한 상태의 기준이 그르다
[s17] 원문: "나머지 금원은 법률상 원인이 없는 것으로서 위 피고들의 원고에 대한 부당이득이 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: value_at_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "국유재산인 원심판결 별지 목록 1 기재 각 토지" -/
  f1 : w.regime = .state
  /-- [s15] 원문: "골프장으로 이용되고 있는 대부료 산정 당시의 이용상태를 기준으로 하여 그 가액을 산출하고" -/
  f2 : w.valuedOn = some .altered
  /-- [s17] 원문: "이 사건 제1토지에 관한 대부료 중 2009년 개정 국유재산법 시행령이 시행되기 전의 대부료 부분" -/
  f3 : ∃ d, w.valuedDate = some d ∧ d < 20090731

theorem holding (w : World) (hf : Findings w) : ValuationWrong w := by
  obtain ⟨d, hd, hlt⟩ := hf.f3
  exact ⟨.altered, .atStart, hf.f2, by simp [properCondition, hf.f1, hd, hlt], by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valuedOn := some .altered
    valuedDate := some 20090730 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다23818-2 — 보정용

법원의 결론: 재산가액을 평가한 상태의 기준이 옳다
[s19] 원문: "위 피고들이 법률상 원인 없이 부당한 이득을 얻은 것으로 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "국유재산인 원심판결 별지 목록 1 기재 각 토지" -/
  f1 : w.regime = .state
  /-- [s15] 원문: "골프장으로 이용되고 있는 대부료 산정 당시의 이용상태를 기준으로 하여 그 가액을 산출하고" -/
  f2 : w.valuedOn = some .altered
  /-- [s19] 원문: "2009. 7. 31. 이후의 이 사건 제1토지에 관한 대부료" -/
  f3 : ∃ d, w.valuedDate = some d ∧ 20090731 ≤ d

theorem holding (w : World) (hf : Findings w) : ValuationRight w := by
  obtain ⟨d, hd, hge⟩ := hf.f3
  exact ⟨.altered, hf.f2, by simp [properCondition, hf.f1, hd, Nat.not_lt.mpr hge]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valuedOn := some .altered
    valuedDate := some 20090731 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C2012Da23818
