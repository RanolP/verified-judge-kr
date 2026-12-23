import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2002-06-14 선고 2000두4095 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-06-14_2000두4095.md` (sha256 `e3068e126494a1a3…`).
문장 대장: `docs/nts39/ledger/2000두4095.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2000Du4095

namespace I1

/-!
## 쟁점 2000두4095-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s10] 원문: "원고는 지방세법 제24조 소정의 제2차 납세의무를 지는 사업양수인에 해당한다고 할 것이다"

**미증명** (rule_gap): 이 쟁점은 구 지방세법 제24조(사업양수인의 지방세 제2차 납세의무)에 관한 것이고 규칙은 국세기본법 제41조·시행령 제22조만 옮겼다(국세기본법 조문은 참조조문에만 있다). 법원은 포괄적 승계(사업양수인 해당)만 판단했고 파기환송했다. 제2차 납세의무의 납부통지일, 양도·양수일, 문제된 취득세의 부과일, 그 세금이 양도된 사업에 관한 것이라는 판단을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "사회통념상 전체적으로 보아 양도인과 동일시되는 정도로 법률상의 지위를 그대로 승계한 포괄적인 승계라고 봄이 상당하므로" -/
  a1 : w.comprehensive

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.noticeDate < 20190212 → Transferee w := by
  intro h
  refine ⟨ha.a1, Or.inl ?_⟩
  simp only [Decree2019Off, hf.f1]
  exact h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2000Du4095
