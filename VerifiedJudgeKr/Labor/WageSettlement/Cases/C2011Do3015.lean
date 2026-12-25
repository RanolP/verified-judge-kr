import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2011-09-08 선고 2011도3015 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2011-09-08_2011도3015.md` (sha256 `5c827d2a71449871…`).
문장 대장: `docs/wage36/ledger/2011도3015.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2011Do3015

namespace I1

/-!
## 쟁점 2011도3015-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s8] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): 피고인의 지위(사업주인지 법인의 대표자인지 등)를 말하는 구절이 없어 Employer를 끌어낼 수 없다. 연말정산환급금이 지급하여야 할 금품(owed)이라는 판단도 결론 문장('제36조 위반죄에 해당한다')에만 들어 있고 따로 말한 구절이 없다(판결문은 '위 법리'라고 하면서 법리를 적지 않았다). 근로자, 퇴직, 14일 이내 미지급, 연장 합의 없음만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전부 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s7] 원문: "2006. 7. 18. 퇴직한" -/
  f2 : w.endKind = some .retire
  /-- [s7] 원문: "그 지급사유가 발생한 날로부터 14일 이내에 지급하지 아니한 사실" -/
  f3 : w.paidWithin14 = some false
  /-- [s7] 원문: "당사자 사이에 지급기일 연장에 관한 합의 없이" -/
  f4 : w.extAgreed = some false
  /-- [s7] 원문: "2006. 7. 18. 퇴직한 근로자" -/
  f5 : w.endDate = some 20060718

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "퇴직한 근로자 공소외 2" -/
  a1 : w.worker

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.worker ∧ Terminated w ∧ NonPayment w ∧ ¬ Extended w := by
  have _ := hf.f1
  refine ⟨ha.a1, ?_, nonPayment_since1981 w hf.f5 (by decide) (Or.inl hf.f3), not_extended_of_no_agreement w hf.f4⟩
  simp [Terminated, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    paidWithin14 := some false
    extAgreed := some false
    worker := True
    endDate := some 20060718 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2011Do3015
