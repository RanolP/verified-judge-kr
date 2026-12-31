import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2025-12-15 선고 2023도6106 (사기·사기미수[원심 변호인에게 상소권이 있는지 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2025-12-15_2023도6106.md` (sha256 `7f18c7818efaab75…`).
문장 대장: `docs/jeop326/ledger/2023도6106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2023Do6106

namespace I1

/-!
## 쟁점 2023도6106-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s10] 원문: "형사소송법 제382조, 제328조 제1항 제2호에 의하여 공소를 기각하기로 하여"

이 판결이 스스로 세운 법리로 증명함: counsel_appeal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인이 2023. 4. 26. 사망하였음에도" -/
  f1 : w.diedOn = some 20230426
  /-- [s8] 원문: "피고인이 2023. 4. 26. 사망하였음에도" -/
  f2 : w.defendantDied = some true
  /-- [s8] 원문: "피고인의 원심 변호인이 2023. 5. 1. 원심법원에" -/
  f3 : w.appealByCounsel = some true
  /-- [s8] 원문: "공소기각 결정이 이루어졌어야 한다는 취지의 기재를 한 상고장을 제출한 사실" -/
  f4 : w.appealSeeksDismissal = some true
  /-- [s8] 원문: "피고인에게 징역 6개월에 집행유예 1년의 유죄판결을 선고한 사실" -/
  f5 : w.appealedGuilty = some true
  /-- [s8] 원문: "2023. 4. 27. 피고인에게 무죄를 선고한 제1심판결을 파기하고" -/
  f6 : w.appealedRulingOn = some 20230427
  /-- [s8] 원문: "무죄를 선고한 제1심판결을 파기하고" -/
  f7 : w.inRetrial = some false

theorem holding (w : World) (hf : Findings w) : DismissOnCounselAppeal w := by
  exact ⟨⟨hf.f3, hf.f4, hf.f5, 20230426, 20230427, hf.f1, hf.f6, by decide⟩, Or.inr (Or.inl ⟨hf.f7, Or.inl hf.f2⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    diedOn := some 20230426
    defendantDied := some true
    appealByCounsel := some true
    appealSeeksDismissal := some true
    appealedGuilty := some true
    appealedRulingOn := some 20230427
    inRetrial := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2023Do6106
