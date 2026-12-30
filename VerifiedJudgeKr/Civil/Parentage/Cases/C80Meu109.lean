import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1981-06-23 선고 80므109 (인지에대한이의)

원문: precedent-kr `가사/대법원/대법원_1981-06-23_80므109.md` (sha256 `08b99a95fd039cd0…`).
문장 대장: `docs/parent847/ledger/80므109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C80Meu109

namespace I1

/-!
## 쟁점 80므109-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s15] 원문: "인지에 대한 이의 소로서 위 인지심판의 효력을 다툴 수는 없다"

이 판결이 스스로 세운 법리로 증명함: judgment_recognition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "인지에 대한 이의의 소로서 위 인지심판의 취소를 구하고 있는 것" -/
  f1 : w.suit = some .recogObjection
  /-- [s11] 원문: "인지청구의 소를 제기하여 1978.11.29 승소심판을 받아 그 심판이 확정된 사실" -/
  f2 : w.recognizedByJudgment = some true

theorem holding (w : World) (hf : Findings w) : JudgmentRecognition w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recogObjection
    recognizedByJudgment := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C80Meu109
