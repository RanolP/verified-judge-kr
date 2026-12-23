import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2014-03-13 선고 2012두10611 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2014-03-13_2012두10611.md` (sha256 `aedb3bd6109f416d…`).
문장 대장: `docs/nts45/ledger/2012두10611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2012Du10611

namespace I1

/-!
## 쟁점 2012두10611-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "원심의 판단은 정당하다"

**미증명** (no_facts): Ground w에는 해제 사유마다 (1) 그 계약이 계산 근거가 된 거래의 효력에 관계된다는 판단(aboutBasis), (2) 법정신고기한 뒤에 해제되었다는 것(AfterDue: 법정신고기한과 해제일), (3) 법인세이므로 특별한 사정이 없다는 판단(¬ laterYearOffset)이 필요하다. 판결문에는 2006·2007사업연도 법인세의 법정신고기한 날짜가 없고, 해제일도 '2008. 7. 1.부터 2009. 3. 31.까지 3차에 걸쳐'라고만 되어 있다. (1)과 (3)을 따로 말하는 판단 구절도 없다(s16은 '원심의 판단은 정당하다'고만 하고, s14의 특별한 사정 법리를 이 사건에 적용해 없다고 말한 구절이 없다). 후단 사유로 본다면 부득이한 사유(unavoidable) 판단 구절도 없다. 원심의 '후발적 경정청구사유에 해당한다'는 결론 자체라 전제로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "분양계약이 수분양자의 분양계약조건 미이행 등으로 해제되어" -/
  f1 : w.event = .rescissionByRight ∨ w.event = .rescissionLater
  /-- [s15] 원문: "분양수입금액 등을 계산하여 법인세를 신고·납부한 사실" -/
  f2 : w.levy = .corporate
  /-- [s15] 원문: "다시 원고는 2009. 5. 8. 피고에게 3차 계약 해제분에 대하여 경정청구를 하였으나" -/
  f3 : w.claimDate = some 20090508

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .rescissionByRight
    levy := .corporate
    claimDate := some 20090508 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2012Du10611
