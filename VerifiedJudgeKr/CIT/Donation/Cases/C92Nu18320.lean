import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1993-05-25 선고 92누18320 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-25_92누18320.md` (sha256 `570bca0e0f9aa082…`).
문장 대장: `docs/cit25/ledger/92누18320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C92Nu18320

namespace I1

/-!
## 쟁점 92누18320-1 — hold-out(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s13] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 가고"

**미증명** (other): 저가양도 사실은 인정된다(partial). 처분 결론까지 남는 다툼 가운데 '정당한 사유'는 그 판단을 전제로 받으면 의제기부금 정의의 요건을 받아 결론을 되풀이하는 것이고, 인정 사정에서 끌어내는 규칙이 없다. 법원은 이 밖에 시가(감정가액), 시행령 제40조 제1항 제2호의 효력, 손비로 계상하지 않은 차액도 기부금인지도 판단했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 이 사건 부동산을 그 판시와 같이 저가양도한" -/
  f1 : w.soldBelowNormal = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "저가양도한 데에 정당한 사유가 있다고 볼 수 없다" -/
  a1 : w.unjustified

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.soldBelowNormal = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    soldBelowNormal := true
    unjustified := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C92Nu18320
