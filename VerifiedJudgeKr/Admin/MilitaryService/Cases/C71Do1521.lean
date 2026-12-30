import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1971-10-11 선고 71도1521 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1971-10-11_71도1521.md` (sha256 `ebcf63ca61e66607…`).
문장 대장: `docs/mil88/ledger/71도1521.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C71Do1521

namespace I1

/-!
## 쟁점 71도1521-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s7] 원문: "피고인에게 무죄를 선고한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: cancelled
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1969.6.30에 동년 10.21.08:00까지 보병 제30사단에 입영하라는" -/
  f1 : w.enlistOn = some 19691021
  /-- [s7] 원문: "위 현역편입 처분이 위 입영 이전인 1969.9.9 병역법 제44조의 규정에 의하여 취소되었음이 뚜렷한" -/
  f2 : w.orderCancelledOn = some 19690909

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_void w (Or.inl ⟨19690909, 19691021, hf.f2, hf.f1, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    enlistOn := some 19691021
    orderCancelledOn := some 19690909 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C71Do1521
