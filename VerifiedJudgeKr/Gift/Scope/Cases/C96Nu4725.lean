import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 1997-11-28 선고 96누4725 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-28_96누4725.md` (sha256 `e49680f64e98d600…`).
문장 대장: `docs/gift2/ledger/96누4725.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C96Nu4725

namespace I1

/-!
## 쟁점 96누4725-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다
[s18] 원문: "법률상의 근거가 없이 행하여진 위법한 처분이 되었다"

이 판결이 스스로 세운 법리로 증명함: unconstitutional_division
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제29조의2 제1항 제1호에 의하여 이 사건 제1부동산의 가액 중 배우자공제액을 초과하는 부분이 증여된 것이라고 보아" -/
  f1 : w.grounds = [.divisionExcess]

theorem holding (w : World) (hf : Findings w) : NotChargeable w := by
  refine Or.inr (Or.inr ⟨by simp [hf.f1], ?_⟩)
  intro g hg h
  simp [hf.f1] at hg
  subst hg
  exact h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.divisionExcess] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96누4725-2 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다
[s22] 원문: "증여세를 부과할 수 있는 법적 근거가 없어지게 된 이상"

이 판결이 스스로 세운 법리로 증명함: unconstitutional_division
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제29조의2 제1항 제1호에 의하여 이 사건 제1부동산의 가액 중 배우자공제액을 초과하는 부분이 증여된 것이라고 보아" -/
  f1 : w.grounds = [.divisionExcess]

theorem holding (w : World) (hf : Findings w) : NotChargeable w := by
  refine Or.inr (Or.inr ⟨by simp [hf.f1], ?_⟩)
  intro g hg h
  simp [hf.f1] at hg
  subst hg
  exact h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.divisionExcess] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C96Nu4725
