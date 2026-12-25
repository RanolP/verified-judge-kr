import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2004-02-13 선고 2002두11479 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두11479.md` (sha256 `33201ac052bb9dc5…`).
문장 대장: `docs/cit28/ledger/2002두11479.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2002Du11479

namespace I1

/-!
## 쟁점 2002두11479-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s16] 원문: "업무와 관련 없이 지급한 가지급금에 해당한다고 판단한 것은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 가지급금 요건(특수관계·대여 실질·업무무관)을 법원의 결론 문장에서 그대로 전제로 받아야 성립한다(순환). 업무관련성을 거래 경위에서 끌어내는 규칙과 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 미지급된 수출대금과 이자 등을 정리회사의 비용부담으로 처리한 사실" -/
  f1 : w.pay = .paidForAnother

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "특수관계에 있는 소외 3 회사" -/
  a1 : w.related
  /-- [s16] 원문: "정리회사의 업무와 관련 없이 지급한" -/
  a2 : ¬ w.businessRelated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .paidForAnother
    related := True
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002두11479-2 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s20] 원문: "원심의 위와 같은 인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 다툼인 '정당한 사유 없음'이 목표의 ¬justified 전제 그 자체다(순환). 착공 지연 경위에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "공장용 부지에 관하여" -/
  f1 : w.ground = .unused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "공장용 부지와 사원아파트용 부지를 법 소정의 유예기간 내에 업무에 사용하지 못한" -/
  a1 : ¬ w.directlyUsed
  /-- [s19] 원문: "유예기간 내에 업무에 사용하지 못한" -/
  a2 : w.gracePassed
  /-- [s19] 원문: "정당한 사유가 있다고 보기 어렵다" -/
  a3 : ¬ w.justified

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .unused
    directlyUsed := False
    gracePassed := True
    justified := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C2002Du11479
