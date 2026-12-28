import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1983-05-24 선고 82도1199 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1983-05-24_82도1199.md` (sha256 `807aaacb04856b65…`).
문장 대장: `docs/jeop326/ledger/82도1199.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C82Do1199

namespace I1

/-!
## 쟁점 82도1199-1 — 보정용

법원의 결론: 다툰 공소기각 사유가 없다
[s15] 원문: "그 중복된 부분을 이중기소로 보아 공소기각의 선고를 하였음은 위법이라 할 것이다."

이 판결이 스스로 세운 법리로 증명함: separate_indictment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "하나의 공소장에 중복하여 기재되어 있는" -/
  f1 : w.sameIndictment = some true

theorem holding (w : World) (hf : Findings w) : ¬ DoubleCharge w := by
  intro h
  exact h.2.2.1 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sameIndictment := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C82Do1199
