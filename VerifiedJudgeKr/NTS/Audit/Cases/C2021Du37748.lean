import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2023-11-02 선고 2021두37748 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-11-02_2021두37748.md` (sha256 `afbd4d4345e9d078…`).
문장 대장: `docs/nts81/ledger/2021두37748.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2021Du37748

namespace I1

/-!
## 쟁점 2021두37748-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s17] 원문: "과세전적부심사의 예외사유에 관한 법리를 오해하거나 판단을 누락하여 판결 결과에 영향을 미친 잘못이 없다"

**미증명** (other): 다툼은 납기전징수(국세 포탈 행위) 예외가 있었는지다. 법리(s14)는 '적극적 행위'와 '긴급한 과세처분의 필요'를 요구하는데, 판단은 '예외사유가 있었다고 보기 어렵다'는 원심 판단(s16) 하나다. 이를 ¬waitHeld .earlyCollection으로 받으면 결론과 같아진다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "과세전적부심사 청구나 그에 대한 결정이 있기 전에 이루어져" -/
  f1 : w.reviewStage = some .beforeClaimOrDecision
  /-- [s16] 원문: "긴급하게 과세처분을 할 필요가 있어" -/
  f2 : w.waitRaised = some [.earlyCollection]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reviewStage := some .beforeClaimOrDecision
    waitRaised := some [.earlyCollection] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2021Du37748
