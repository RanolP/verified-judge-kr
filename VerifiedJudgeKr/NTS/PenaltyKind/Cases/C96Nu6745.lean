import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1997-06-13 선고 96누6745 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누6745.md` (sha256 `672044b04e9df46f…`).
문장 대장: `docs/nts47/ledger/96누6745.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C96Nu6745

namespace I2

/-!
## 쟁점 96누6745-2 — hold-out(사후 검증)

법원의 결론: 적법
[s15] 원문: "가산세부과처분이 피고의 귀책사유에 기한 것임을 전제로"

**미증명** (rule_gap): 다툼은 가산세가 과세관청의 토지등급 적용 잘못(증액경정)에서 생긴 것이어서 재산권 보장에 반해 무효인지다. 과세관청 귀책이나 위헌을 가르는 규칙이 없어, 무신고라는 다투지 않는 사실만으로 부과요건을 보이는 것은 다툼을 가르지 않는다(부분 증명).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "과세표준확정신고기간 내에 그 신고 및 자진납부의무를 이행하지 아니함" -/
  f1 : w.filing = .missed
  /-- [s15] 원문: "양도소득세 및 방위세에 관한 가산세" -/
  f2 : w.kind = some .noReturn

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoReturnBreach w := by
  simp [NoReturnBreach, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    filing := .missed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C96Nu6745
