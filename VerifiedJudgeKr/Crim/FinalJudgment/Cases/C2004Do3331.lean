import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2004-08-20 선고 2004도3331 (상습사기)

원문: precedent-kr `형사/대법원/대법원_2004-08-20_2004도3331.md` (sha256 `1be0f87bf7ac948b…`).
문장 대장: `docs/jeop326/ledger/2004도3331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2004Do3331

namespace I1

/-!
## 쟁점 2004도3331-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s12] 원문: "이 사건 공소제기는 이중기소에 해당한다고 하여 이 사건 공소에 대하여 공소기각의 판결을 선고하였는바, 기록과 위에서 본 법리에 비추어 보면 이와 같은 원심의 조치는 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 순환: 두 범죄사실이 상습사기의 포괄일죄라는 관계(죄수)는 상고이유로 다툰 점이라(s12) 전제로 받지 않는다. 또 이 사건 약식기소(2002. 11. 28.) 때 먼저 발령된 약식명령은 2002. 11. 23. 형식상 확정되어 있다가 뒤에 정식재판청구권이 회복되었다. 이를 공소제기 때 계속 중(earlierPending)으로 보는 것도 상고이유로 다툰 점이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2002. 11. 28. 약식기소되어" -/
  f1 : w.sameIndictment = some false
  /-- [s12] 원문: "제1범죄사실에 대한 공소에 대하여 판결이 선고되지 않은 상태에서 2004. 1. 20. 이 사건 공소사실에 대하여 제1심이 유죄의 판결을 선고하였는데" -/
  f2 : w.act = some (.stated true)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ AfterCutoff w := by
  simp [AfterCutoff, AfterCutoffOf, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sameIndictment := some false
    act := some (.stated true)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2004Do3331
