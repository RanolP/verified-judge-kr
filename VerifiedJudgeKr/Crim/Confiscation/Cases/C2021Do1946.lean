import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2021-04-29 선고 2021도1946 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2021-04-29_2021도1946.md` (sha256 `9b35bd177df24456…`).
문장 대장: `docs/confisc48/ledger/2021도1946.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2021Do1946

namespace I1

/-!
## 쟁점 2021도1946-1 — 검증용(사후 검증)

법원의 결론: 명한 추징이 옳다(요건과 금액)
[s10] 원문: "추징금 산정에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 쟁점은 필로폰의 가액을 어떤 가격으로 매기는지다. 매매알선은 실제 거래된 가격, 교부는 소매가격, 투약은 1회 투약분 가격을 기준으로 한다는 법리(s8)가 규칙에 없다. 판결문도 추징액과 산정 방법을 "그 판시와 같은 방법"(s9)이라고만 해서 금액(total, ordered)을 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "마약류 관리에 관한 법률 제67조" -/
  f1 : w.basis = .drug67
  /-- [s9] 원문: "13g을 무상으로 교부받아 수수한 후, 그중 일부는 투약하고" -/
  f2 : w.handled = some true
  /-- [s9] 원문: "그중 일부는 투약하고" -/
  f3 : w.state = some .gone

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    handled := some true
    state := some .gone }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2021Do1946
