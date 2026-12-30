import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1969-07-29 선고 69도998 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1969-07-29_69도998.md` (sha256 `32f7dd590f59288a…`).
문장 대장: `docs/mil88/ledger/69도998.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C69Do998

namespace I1

/-!
## 쟁점 69도998-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s20] 원문: "입영하지 아니한 데는 정당한 사유가 있다고 볼 수 있다"

이 판결이 스스로 세운 법리로 증명함: blocked_arrived
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "입영 지정일인 1967.11.20 8:00까지 육군 제2훈련소 수용연대에 갔으나" -/
  f1 : w.arrived = some true
  /-- [s20] 원문: "입영이 불가능하므로 돌아가라고 지시 하였기에 피고인이 지시에 따라서 귀향하고 입영하지 아니한 것" -/
  f2 : w.blocked = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_cause w (Or.inr (Or.inl ⟨hf.f2, Or.inl hf.f1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    arrived := some true
    blocked := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C69Do998
