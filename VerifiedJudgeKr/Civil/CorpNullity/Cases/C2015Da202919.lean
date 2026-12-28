import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2015-12-10 선고 2015다202919 (신주인수권부사채발행무효확인)

원문: precedent-kr `민사/대법원/대법원_2015-12-10_2015다202919.md` (sha256 `a9a3b3ef057914eb…`).
문장 대장: `docs/corpnull429/ledger/2015다202919.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2015Da202919

namespace I1

/-!
## 쟁점 2015다202919-1 — 보정용

법원의 결론: 무효사유가 없다(본안)
[s14] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 순환: 정관이 정한 긴급한 자금조달의 필요가 있었는지, 경영권 방어 목적이었는지, 현저하게 불공정했는지가 모두 상고이유로 다툰 점이고, 판결문은 원심이 "그 판시와 같은 이유로" 그렇게 판단했다는 결론만 적었다. 평가를 받치는 원자 사실(발행일, 배정 방식, 자금 사정)은 적혀 있지 않다. 다툰 평가를 전제로 받지 않으므로 미증명으로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 신주인수권부사채의 발행" -/
  f1 : w.act = some .bond

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2015Da202919
