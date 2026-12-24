import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2009-12-10 선고 2007두11955 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-10_2007두11955.md` (sha256 `7efafa412928ed3c…`).
문장 대장: `docs/cit19/ledger/2007두11955.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2007Du11955

namespace I1

/-!
## 쟁점 2007두11955-1 — 보정용

법원의 결론: 손금에 산입한다
[s10] 원문: "적어도 소외 1 주식회사 발행 어음채무액은 원고가 포스코의 석도강판 판매점사업을 개시하기 위하여 면책적으로 인수하면서 중복석판에 대한 구상권 등을 포기한 것으로서 이 사건 조항 소정의 ‘기부금 등’에 해당하고, 그 영업권은 사업을 개시한 때인 2001. 10. 4.경에 취득한 것으로 볼 수 있다 할 것이다"

**미증명** (rule_gap): 다툼은 인수한 채무액이 영업권(사업 개시 관련 기부금 등)인가 접대비인가다. '구상권 등을 포기한 것'은 법리의 요건을 이 사건에 적용한 판단이고, 채무 인수 사실에서 이를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 법인과 이 사건 물품대금 채무의 인수를 조건으로 부산·영남지역에서의 석도강판 판매점계약을 체결하기로 하였고" -/
  f1 : w.assumedDebtToStart = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "중복석판에 대한 구상권 등을 포기한 것" -/
  a1 : w.recourseWaived

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.assumedDebtToStart = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedDebtToStart := true
    recourseWaived := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2007Du11955
