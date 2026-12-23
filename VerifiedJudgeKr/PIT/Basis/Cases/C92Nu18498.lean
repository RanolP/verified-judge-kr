import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-03-23 선고 92누18498 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-03-23_92누18498.md` (sha256 `4f5cec2ea73c6e10…`).
문장 대장: `docs/pit96/ledger/92누18498.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu18498

namespace I1

/-!
## 쟁점 92누18498-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준시가에 의하여 양도차익을 산정한 이 사건 과세처분이 정당하다고 판단하였는바 기록에 비추어 원심의 판단은 수긍이 되고"

**미증명** (no_facts): Lawful w(기준시가 과세)에는 ¬ FilingGround w와 ¬ PublicGround w가 필요하다. (1) 규칙의 FilingGround.docs는 신고가 없어도 확정신고기한까지 증빙서류를 냈으면 성립하는데(90누5429 법리), 판결문에는 예정신고·확정신고를 하지 않았다는 구절만 있고 기한 안에 증빙서류를 내지 않았다는 구절이 없다. (2) 교환 상대방 '소외인'이 개인인지, 원고가 누구에게서 취득했는지, 실지거래가액이 확인되는지에 관한 구절이 없어 법인 등과의 거래 사유(PublicGround)가 없다는 것도 끌어낼 수 없다. 양도일이 없어 시기는 판결문의 법률 표기(제4281호로 개정되기 전의 것)로 골랐다. 기준시가 원칙 시기라는 점과 무신고만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법 (1990.12.31. 법률 제4281호로 개정되기 전의 것)제23조 제4항" -/
  f2 : w.lawBefore = some 4281
  /-- [s9] 원문: "원고가 그 소유였던 이 사건 대지를 교환에 의하여 소외인에게 양도된 사실" -/
  f3 : w.asset = .realty
  /-- [s9] 원문: "원고가 양도차익예정신고나 과세표준확정신고를 한 바 없으므로" -/
  f4 : w.prelim = .none
  /-- [s9] 원문: "원고가 양도차익예정신고나 과세표준확정신고를 한 바 없으므로" -/
  f5 : w.final = .none
  /-- [s9] 원문: "기준시가에 의하여 양도차익을 산정한 이 사건 과세처분" -/
  f6 : w.assessed = .standard
  /-- [m1] 원문: "같은법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f7 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 양도가 위 시행령 제170조 제4항 제2호에 해당한다거나 그 양도로 인하여 소득이 없었음을 인정할 증거가 없고" -/
  a1 : ¬ w.directiveDeal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ NoFiling w := by
  exact ⟨⟨by simp [LawHas, Has, hf.f1, hf.f2], by simp [LawLacks, Lacks, hf.f1, hf.f2], Or.inl hf.f3⟩, hf.f4, hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 12767 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C92Nu18498
