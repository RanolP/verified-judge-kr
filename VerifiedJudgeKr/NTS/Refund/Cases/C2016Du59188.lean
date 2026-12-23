import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2020-01-30 선고 2016두59188 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-01-30_2016두59188.md` (sha256 `f224267499178a1d…`).
문장 대장: `docs/nts45/ledger/2016두59188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2016Du59188

namespace I1

/-!
## 쟁점 2016두59188-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s13] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 후발적 경정청구사유 및 요건에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 해제권 행사에 따른 해제가 사유가 되려면 규칙상 aboutBasis(계산 근거가 된 거래의 효력과 관계되는 계약), AfterDue(법정신고기한 뒤에 발생), ¬GroundBarred가 있어야 한다. 대법원 판결문에는 사실관계가 전혀 없다: 법정신고기한과 해제일의 날짜가 없어 AfterDue를 끌어낼 수 없고, 이 사건 매매계약이 당초 신고의 계산 근거가 된 거래의 효력과 관계된다는 판단 구절도 없다. 남는 구절은 '후발적 경정청구사유에 해당한다'(s12)는 결론 자체다. 세목이 법인세라는 인정사실 구절도 없다(사건명과 일반 법리 문장 s16뿐). 특별한 사정이 없다는 판단(a2)에서 ¬GroundBarred만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "계약이 해제권의 행사에 의하여 해제되었음이 증명된 이상" -/
  a1 : w.event = .rescissionByRight
  /-- [s18] 원문: "이 사건 각 토지 매매계약의 해제에 후발적 경정청구사유가 될 수 없는 특별한 사정이 존재하지 않는다고 판단하였다" -/
  a2 : ¬ w.laterYearOffset

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ¬ GroundBarred w := by
  have _ := ha.a1
  intro h
  exact ha.a2 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .rescissionByRight }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2016Du59188
