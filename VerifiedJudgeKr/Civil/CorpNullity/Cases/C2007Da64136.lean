import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2008-01-10 선고 2007다64136 (주식회사합병무효청구)

원문: precedent-kr `민사/대법원/대법원_2008-01-10_2007다64136.md` (sha256 `3408a9f5bce6c22b…`).
문장 대장: `docs/corpnull429/ledger/2007다64136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2007Da64136

namespace I1

/-!
## 쟁점 2007다64136-1 — 보정용

법원의 결론: 무효사유가 없다(본안)
[s13] 원문: "원심의 이러한 사실인정과 판단은 옳은 것으로 수긍이 가고"

**미증명** (no_facts): 순환: 합병비율이 현저하게 불공정한지가 다툰 점이고, 무효가 아니라는 결론은 그 평가를 부정한 법원의 판단에서 나온다. 규칙의 ratioUnfair는 원자 사실로 풀리지 않는 평가 술어라 법원의 결론을 전제로 받지 않고는 증명할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 풍만제지 주식회사(이하 ‘풍만제지’라 한다)를 흡수합병할 당시" -/
  f1 : w.act = some .merger

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .merger }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2007Da64136
