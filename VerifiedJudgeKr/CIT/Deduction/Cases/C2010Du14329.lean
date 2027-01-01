import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2012-09-27 선고 2010두14329 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-09-27_2010두14329.md` (sha256 `6c095d43c8740ac4…`).
문장 대장: `docs/cit19/ledger/2010두14329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2010Du14329

namespace I1

/-!
## 쟁점 2010두14329-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s13] 원문: "앞서 본 법리에 비추어 기록을 살펴보면, 원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 추가로 지급하였다고 이 사건 소송에서 주장하는 특별상여금 등" -/
  f1 : w.claimsExtraCost = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "2003사업연도 501,727,336원, 2005사업연도 656,056,037원을 가공노무비로 보아 손금불산입하고" -/
  a1 : w.reportedFalse = true
  /-- [s12] 원문: "실제의 지출사실을 인정할 증거가 없어" -/
  a2 : w.noEvidence = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDeductible w := by
  exact .shamCost ha.a1 hf.f1 ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedFalse := true
    claimsExtraCost := true
    noEvidence := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I4

/-!
## 쟁점 2010두14329-4 — 보정용

법원의 결론: 손금에 산입한다
[s33] 원문: "이 사건 공상처리비는 이 사건 하도급계약에 따른 원고의 수익과 직접 관련된 비용으로서, 이를 원고가 지에스건설과 사이에 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하기 위하여 지출한 접대비로 볼 수는 없다고 할 것이다"

**미증명** (rule_gap): 다툼은 공상처리비가 접대비인가이다. 같은 판결의 일반 법리는 수익 직접 관련 비용을 섣불리 접대비로 단정하지 말라는 데 그치고, 계약의 일부·대가관계인 지출은 접대비가 아니라는 말은 이 사건 적용뿐이다. '수익과 직접 관련'을 받으면 결론을 되풀이한다.
-/

end I4

end VJK.CIT.Deduction.Cases.C2010Du14329
