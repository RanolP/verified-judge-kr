import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2014-01-29 선고 2013두18810 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-01-29_2013두18810.md` (sha256 `bca002523774216d…`).
문장 대장: `docs/nts45/ledger/2013두18810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2013Du18810

namespace I1

/-!
## 쟁점 2013두18810-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s24] 원문: "이는 국세기본법 시행령 제25조의2 제2호에 준하는 사유로서 국세기본법 시행령 제25조의2 제4호가 규정한 후발적 경정청구사유에 해당한다"

**미증명** (no_facts): 규칙의 Ground w는 채무자 도산 사유에 '법정신고기한이 지난 후에 발생'(AfterDue: due < eventDate)을 요구한다. 판결문에는 법정신고기한을 말하는 구절이 없다('2008. 5.경', '2009. 5.경 신고·납부하였다'만 있고 기한이 언제인지, 기한 내 신고인지 없다). 사유 발생일도 하나의 날짜로 적혀 있지 않다(부도 '2009. 9.경', 현진 회생계획 인가 2010. 9. 7., 현진에버빌 파산선고 2010. 2. 9.로 회사마다 다르고, 법원이 어느 날에 회수불능이 되었는지 특정하지 않았다). 그래서 사유 해당 가운데 시점 요건을 뺀 부분만 부분 증명했다. 경정청구일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "영업수지 악화와 이자 부담의 급격한 증가 등을 견디지 못하고 2009. 9.경 모두 부도처리 되었다" -/
  f1 : w.event = .debtorInsolvent
  /-- [s18] 원문: "원고들은 2008. 5.경과 2009. 5.경 그 배당금 전액을 배당소득으로 하여 2007년 및 2008년 귀속 종합소득세를 신고·납부하였다" -/
  f2 : w.claimant = .taxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "이 사건 미수령 배당금채권은 소외 회사들의 도산 등으로 인하여 회수불능이 되어 장래 그 소득이 실현될 가능성이 전혀 없게 된 것이 객관적으로 명백하고" -/
  a1 : w.unrealizable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.event = .debtorInsolvent ∧ (w.unrealizable ∨ w.similar) := by
  exact ⟨hf.f1, Or.inl ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .debtorInsolvent
    unrealizable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2013Du18810
