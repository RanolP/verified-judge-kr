import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2003-03-11 선고 2002두4068 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-03-11_2002두4068.md` (sha256 `ca373f87b59e6e9e…`).
문장 대장: `docs/cit28/ledger/2002두4068.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2002Du4068

namespace I1

/-!
## 쟁점 2002두4068-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s9] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (rule_gap): 예치가 자금의 대여(또는 그에 준하는 것)인지를 정하는 규칙이 없고, 판결문은 예치를 대여로 보는 별도 판단 없이 "가지급금에 해당"(결론)만 말한다. 결론 구절을 판단 전제로 받으면 순환이라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 자금을 예치한 사실" -/
  f1 : w.pay = .deposit

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "특수관계자인 소외 일진파이낸스 주식회사" -/
  a1 : w.related
  /-- [s8] 원문: "원고의 업무와 관련 없이 지급된" -/
  a2 : ¬ w.businessRelated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.related ∧ ¬ w.businessRelated := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .deposit
    related := True
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2002Du4068
