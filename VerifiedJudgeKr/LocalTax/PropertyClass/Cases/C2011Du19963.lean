import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2013-07-26 선고 2011두19963 (재산세등 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-26_2011두19963.md` (sha256 `a965bdbad7bf22df…`).
문장 대장: `docs/ltx106/ledger/2011두19963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2011Du19963

namespace I1

/-!
## 쟁점 2011두19963-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s13] 원문: "구 지방세법 시행령 제132조 제5항 제24호가 규정한 분리과세대상 토지에 해당하지 않는다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: dev_act_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 종전의 도시계획법에 따라 사업시행자 지정 및 실시계획변경인가를 받아 시가지조성사업에 제공하고 있는 이 사건 토지" -/
  f1 : w.devLaw = some .oldUrbanPlanningAct

theorem holding (w : World) (hf : Findings w) : ¬ SepDevSite w := by
  intro h
  rcases h with h | h <;> (rw [hf.f1] at h; simp at h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    devLaw := some .oldUrbanPlanningAct }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2011Du19963
