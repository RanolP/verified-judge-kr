import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1998-10-27 선고 97누7233 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-10-27_97누7233.md` (sha256 `f7440c148900d032…`).
문장 대장: `docs/ntc9/ledger/97누7233.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C97Nu7233

namespace I2

/-!
## 쟁점 97누7233-2 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s12] 원문: "자산합산대상가족에 대한 납세고지절차에 관한 법리를 오해하여 판결에 영향을 미친 위법"

이 판결이 스스로 세운 법리로 증명함: aggregation_both
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법" -/
  f1 : w.tax = some .income
  /-- [s12] 원문: "자산합산대상가족인 원고" -/
  f2 : w.aggregated = true
  /-- [s12] 원문: "합산된 종합소득에 대한 전체 세액에 미친다고 보아, 그것만이 기재된 납세고지서의 송달" -/
  f3 : .aggregation ∈ w.missing

theorem holding (w : World) (hf : Findings w) : NoCure w → Unlawful w := by
  intro h
  exact ⟨.aggregation, .aggregation hf.f1 hf.f2, Or.inl hf.f3, h .aggregation⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    aggregated := true
    missing := [.aggregation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C97Nu7233
