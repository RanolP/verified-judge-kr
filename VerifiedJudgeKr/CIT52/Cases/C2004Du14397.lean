import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-02-24 선고 2004두14397 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-02-24_2004두14397.md` (sha256 `4a3830802635bb5d…`).
문장 대장: `docs/cit52/ledger/2004두14397.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Du14397

namespace I1

/-!
## 쟁점 2004두14397-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s14] 원문: "부당행위계산 부인의 대상에 해당한다고 판단한 것은 정당하고"

**미증명** (no_facts): 대법원은 무주택 사용인 단서(구 시행령 제46조 제2항 제7호 단서)에 해당하지 않는다는 점만 판단했다. 대출 이자율과 시가 이자율(저율 대부, Below w), 경제적 합리성 결여(¬ w.rational)를 말하는 구절이 판결문에 없다. 특수관계(사용인)만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m3] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제7호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s16] 원문: "이 사건 주택자금의 대출" -/
  f3 : w.form = .lending
  /-- [s12] 원문: "주택을 취득한 후에야 대출신청을 한 사용인들" -/
  f4 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "‘무주택 사용인’에 해당한다고 볼 수 없으며" -/
  a1 : w.employeeHousing = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ w.employeeHousing = false := by
  exact ⟨Or.inl ⟨.officerOrEmployee, hf.f4, trivial⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2004Du14397
