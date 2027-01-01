import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2002-02-08 선고 2000두9847 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-02-08_2000두9847.md` (sha256 `18b3f83abfca22a2…`).
문장 대장: `docs/ltx106/ledger/2000두9847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2000Du9847

namespace I1

/-!
## 쟁점 2000두9847-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s9] 원문: "종합토지세의 분리과세 대상으로 삼지 않고 종합합산과세의 대상으로 삼은 이 사건 부과처분이 적법하다"

이 판결이 스스로 세운 법리로 증명함: farm_actual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "과세기준일 현재 실제 경작에 사용하지 않고 있는 이 사건 토지" -/
  f1 : w.cultivated = some false

theorem holding (w : World) (hf : Findings w) : ¬ w.otherClass → GeneralAgg [.farm] w := by
  refine generalAgg_one ?_
  intro ⟨h, _⟩
  rw [hf.f1] at h; simp at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cultivated := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2000Du9847
