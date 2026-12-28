import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2017-03-23 선고 2015다248342 (주주총회결의취소(상장회사의 주주명부상 주주가 회사를 상대로 주주총회결의의 취소 등을 구하는 사건))

원문: precedent-kr `민사/대법원/대법원_2017-03-23_2015다248342.md` (sha256 `78862b0216818449…`).
문장 대장: `docs/corpnull429/ledger/2015다248342.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2015Da248342

namespace I1

/-!
## 쟁점 2015다248342-1 — 검증용(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s43] 원문: "실질주주명부상 주주인 원고는 피고에 대한 관계에서 주주권을 행사할 권한을 가지므로"

이 판결이 스스로 세운 법리로 증명함: register_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "피고가 발행한 주식을 장내매수한 후 실질주주명부에의 기재까지 마친 사실을 알 수 있다" -/
  f1 : w.onRegister = some true

theorem holding (w : World) (hf : Findings w) : MayExercise w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2015Da248342
