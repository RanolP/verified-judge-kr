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

**미증명** (rule_gap): 이 판결이 판단한 점은 피고인이 죽은 뒤 원심 변호인이 공소기각 결정을 구하며 낸 상고가 적법한지다(s7, s9). 규칙에는 상소권과 그 대리 행사의 법리가 없다. 피고인이 사망했다는 사실(s8)만으로 제328조 제1항 제2호의 사유를 끌어낸 종전 증명은 다툰 점을 다루지 않아 내렸다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인이 2023. 4. 26. 사망하였음에도" -/
  f1 : w.defendantDied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendantDied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2023Do6106
