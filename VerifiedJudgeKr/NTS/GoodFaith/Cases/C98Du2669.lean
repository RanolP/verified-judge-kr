import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1999-10-26 선고 98두2669 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-10-26_98두2669.md` (sha256 `3c0c324962765964…`).
문장 대장: `docs/nts15/ledger/98두2669.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C98Du2669

namespace I1

/-!
## 쟁점 98두2669-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s16] 원문: "법리오해의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: correction_not_retro
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "개별공시지가 경정결정 자체" -/
  f1 : w.ruleKind = .valuationCorrection

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  exact no_retro_of_kind w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ruleKind := .valuationCorrection }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C98Du2669
