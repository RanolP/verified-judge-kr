import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2017-12-28 선고 2017두56827 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-28_2017두56827.md` (sha256 `6b387a0d72929595…`).
문장 대장: `docs/cit28/ledger/2017두56827.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2017Du56827

namespace I2

/-!
## 쟁점 2017두56827-2 — 검증용(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s35] 원문: "비업무용 부동산에 관한 규정이 적용될 수는 없다"

이 판결이 스스로 세운 법리로 증명함: officer_housing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "법인이 주주인 임원에게 거주용 주택을 무상 또는 유상으로 사용하도록 한 것" -/
  f1 : w.officerHousing = true

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact absurd h.2.2.2.2.2.2 (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    officerHousing := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C2017Du56827
