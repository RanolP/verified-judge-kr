import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1998-03-13 선고 97누17469 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-13_97누17469.md` (sha256 `70a085935107ac8c…`).
문장 대장: `docs/nts39/ledger/97누17469.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C97Nu17469

namespace I1

/-!
## 쟁점 97누17469-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s11] 원문: "같은 취지의 원심판단은 정당하고, 거기에 사업양수인의 제2차 납세의무에 관한 법리오해의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 법원은 사업장별 포괄 승계(사업양수인 해당)만 판단했다. 제2차 납세의무의 납부고지일(시행령 제22조의 버전), 사업의 양도·양수일, 문제된 부가가치세의 신고일·부과일(양도일 이전 확정 여부), 그 세금이 양도된 지점의 사업에 관한 것이라는 판단을 말하는 구절이 판결문에 없어 Timing41 w와 w.taxOfBusiness가 증명되지 않는다. 납부고지일을 가정으로 둔 사업양수인 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고는 각자 독립된 사업단위인 이 사건 각 지점에 관하여 양도인인 소외 회사와 동일시되는 정도의 법률상 지위를 승계하였다 할 것이다" -/
  a1 : w.comprehensive

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.noticeDate < 20190212 → Transferee w := by
  intro h
  refine ⟨ha.a1, Or.inl ?_⟩
  simp only [Decree2019Off, hf.f2]
  exact h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C97Nu17469
