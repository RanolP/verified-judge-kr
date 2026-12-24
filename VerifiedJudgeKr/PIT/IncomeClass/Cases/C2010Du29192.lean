import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2013-02-28 선고 2010두29192 (소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-28_2010두29192.md` (sha256 `ccc8ca06b89f9836…`).
문장 대장: `docs/pit20/ledger/2010두29192.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2010Du29192

namespace I1

/-!
## 쟁점 2010두29192-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s19] 원문: "이와 같은 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: business_test
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "제1부동산을 임대하던 중 2001. 3. 15. 이를 양도" -/
  f1 : w.transferred = some .landBuilding

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "되팔아 수익을 얻기 위해" -/
  a1 : w.profitPurpose
  /-- [s18] 원문: "매매거래를 계속 반복한" -/
  a2 : w.continuity

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BusinessIncome w := by
  exact Or.inl ⟨Or.inr (Or.inl hf.f1), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferred := some .landBuilding
    profitPurpose := True
    continuity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I4

/-!
## 쟁점 2010두29192-4 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s54] 원문: "부동산공급업의 범위에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: business_test, buyer_position
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "매수인 지위를 양도" -/
  f1 : w.transferred = some .buyerPosition

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "되팔아 수익을 얻기 위해" -/
  a1 : w.profitPurpose
  /-- [s18] 원문: "매매거래를 계속 반복한" -/
  a2 : w.continuity

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BusinessIncome w := by
  exact Or.inl ⟨Or.inr (Or.inr hf.f1), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferred := some .buyerPosition
    profitPurpose := True
    continuity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.IncomeClass.Cases.C2010Du29192
