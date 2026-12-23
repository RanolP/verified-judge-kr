import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2018-05-15 선고 2018두30471 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-05-15_2018두30471.md` (sha256 `bd21cdcaf4529d9b…`).
문장 대장: `docs/nts45/ledger/2018두30471.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2018Du30471

namespace I1

/-!
## 쟁점 2018두30471-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s19] 원문: "이는 구 국세기본법 제45조의2 제4항, 제2항 제5호, 구 국세기본법 시행령 제25조의2 제4호가 규정한 후발적 경정청구사유에 해당한다"

**미증명** (no_facts): Ground w(채무자 도산)는 회수불능 판단(a1) 말고도 사유가 법정신고기한(제4항 준용 청구에서는 원천징수세액의 납부기한)이 지난 후에 발생했을 것(AfterDue)을 요구한다. 판결문에는 원고가 2013. 11. 10. 원천징수세액을 납부했다는 구절(s15, s17)만 있고 그 납부기한이 언제인지 말하는 구절이 없어 due를 옮기지 못했다. AfterDue w가 있으면 Ground w가 나온다는 점만 부분 증명했다. 경정청구는 2014. 5. 16.과 2014. 12. 2. 두 번 있었는데(s17) claimDate 필드가 하나라 옮기지 않았다. 법원은 기간 준수와 지급명세서 기한 내 제출 여부는 판단하지 않았다(지급명세서를 '제출'했다는 구절만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 회생계획에는 이 사건 급여와 퇴직금 채무의 대부분을 면제하는 내용이 포함되었다" -/
  f1 : w.event = .debtorInsolvent
  /-- [s12] 원문: "2014. 3. 18.에는 회생계획(이하 ‘이 사건 회생계획’이라고 한다)이 인가되었다" -/
  f2 : w.eventDate = some 20140318
  /-- [s15] 원문: "이에 관한 소득세를 원천징수하여 납부하였다" -/
  f3 : w.whPaid = true
  /-- [s19] 원문: "원고의 이 사건 급여와 퇴직금에 관한 소득세 원천징수의무" -/
  f4 : w.claimant = .withholdingAgent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "회수불능이 되어 장래 그 소득이 실현될 가능성이 전혀 없음이 객관적으로 명백하고" -/
  a1 : w.unrealizable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : AfterDue w → Ground w := by
  intro h
  simp only [Ground, hf.f1]
  exact ⟨Or.inl ha.a1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .debtorInsolvent
    eventDate := some 20140318
    whPaid := true
    claimant := .withholdingAgent
    unrealizable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2018Du30471
