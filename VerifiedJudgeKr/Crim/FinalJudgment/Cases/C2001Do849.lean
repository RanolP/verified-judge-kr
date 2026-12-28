import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2002-11-22 선고 2001도849 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2002-11-22_2001도849.md` (sha256 `bcdbe8855f5b6ec5…`).
문장 대장: `docs/jeop326/ledger/2001도849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2001Do849

namespace I1

/-!
## 쟁점 2001도849-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s17] 원문: "이중처벌에 해당한다고 볼 수 없다"

**미증명** (other): 순환: 안전운전의무 불이행(범칙행위)과 교통사고처리특례법위반죄의 동일성이 다툰 바로 그 점이고 이 법원이 원심의 동일성 판단을 뒤집었으므로 "별개의 행위"라는 판단을 전제로 받지 않았다. 범칙금 납부에 확정판결에 준하는 효력이 있다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 날 관할 경찰서장으로부터 도로교통법 제118조, 제44조에 따라 범칙금 40,000원의 납부 통고를 받고" -/
  f1 : w.prior = some .trafficNotice
  /-- [s9] 원문: "범칙금 40,000원의 납부 통고를 받고" -/
  f2 : w.noticeIssued = some true
  /-- [s9] 원문: "그 달 17일 그 범칙금을 납부한 사실을 인정한 다음" -/
  f3 : w.noticePaid = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .trafficNotice
    noticeIssued := some true
    noticePaid := some true
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2001Do849
