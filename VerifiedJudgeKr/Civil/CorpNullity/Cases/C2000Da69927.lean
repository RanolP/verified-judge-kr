import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2002-12-24 선고 2000다69927 (주주총회결의부존재확인등)

원문: precedent-kr `민사/대법원/대법원_2002-12-24_2000다69927.md` (sha256 `94d40a0c1d4dc7e6…`).
문장 대장: `docs/corpnull429/ledger/2000다69927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2000Da69927

namespace I1

/-!
## 쟁점 2000다69927-1 — 보정용

법원의 결론: 회사에 대하여 주주권을 행사할 수 없다
[s18] 원문: "최소한 피고 회사에 대한 관계에 있어서는 주주명부상의 주주 전원이 참석하여 총회를 개최하는 데 동의하였다고 볼 수 없어"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고 회사의 주주명부상 주주 명의를 복구하거나 혹은 피고 회사에 대하여 그 명의의 복구를 요청함이 없이" -/
  f1 : w.onRegister = some false
  /-- [s18] 원문: "피고 회사에 대하여 그 명의의 복구를 요청함이 없이" -/
  f2 : w.refused = some false
  /-- [s18] 원문: "피고 회사의 발행주식은 원고 1과 소외 1이 각 1,750주, 원고 1의 처인 소외 4가 1,500주를 소유하게 되었고, 이는 1996. 6. 27. 당시 피고 회사의 주주명부에도 등재되었는데" -/
  f3 : w.registerNames = some ["원고 1", "소외 1", "소외 4"]
  /-- [s15] 원문: "소외 2와 함께 피고 회사의 1996. 11. 21. 자 임시주주총회를 개최하여" -/
  f4 : w.metBy = some ["소외 1", "소외 2"]

theorem holding (w : World) (hf : Findings w) : ¬ MayExercise w ∧ NotAllRegisteredMet w := by
  refine ⟨by simp [MayExercise, hf.f1, hf.f2], _, _, "원고 1", hf.f3, hf.f4, by simp, by simp⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false
    refused := some false
    registerNames := some ["원고 1", "소외 1", "소외 4"]
    metBy := some ["소외 1", "소외 2"] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2000Da69927
