import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2006-02-09 선고 2005도9230 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2006-02-09_2005도9230.md` (sha256 `e5fe8abad20b6bed…`).
원심: 서울중앙지방법원 2005-11-16 선고 2005노377, precedent-kr `형사/하급심/서울중앙지방법원_2005-11-16_2005노377.md` (sha256 `e0d603306a4cfaaa…`).
문장 대장: `docs/wage36/ledger/2005도9230.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2005Do9230

namespace I1

/-!
## 쟁점 2005도9230-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s13] 원문: "임금 등 체불의 면책에 관한 피고인의 주장을 배척하고 원심 판시 범죄사실을 유죄로 인정한 것은 정당하다"

**미증명** (other): 순환: 상고심에서 다툰 것은 책임조각(임금 지급을 위해 최선의 노력을 다했는데도 피할 수 없었는지) 하나다(s13, s14, a44). 그 배척을 증명하려면 바로 그 평가의 부정(¬ bestEfforts)을 전제로 받아야 하고, s12의 '변제노력이 있었다거나 변제계획이 제시된 바 없고'를 옮길 원자 사실 필드가 없다. 다투지 않은 본문 요건은 원심 범죄사실로 서지만(근로자·사용자·지급의무는 판단 전제) 결론을 가르는 점이 아니어서, 사실에서 나오는 퇴직과 14일 이내 미지급만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [원심 서울중앙지방법원 2005-11-16 선고 2005노377 · a100] 원문: "2001. 3. 19.부터 2003. 4. 30.까지 위 회사에서 근무하다가 퇴직한 근로자"
  상급심이 수긍함: [s13] "원심 판시 범죄사실을 유죄로 인정한 것은 정당하다" -/
  f2 : w.endKind = some .retire
  /-- [원심 서울중앙지방법원 2005-11-16 선고 2005노377 · a100] 원문: "2003. 4. 30.까지 위 회사에서 근무하다가 퇴직한 근로자"
  상급심이 수긍함: [s13] "원심 판시 범죄사실을 유죄로 인정한 것은 정당하다" -/
  f3 : w.endDate = some 20030430
  /-- [원심 서울중앙지방법원 2005-11-16 선고 2005노377 · a101] 원문: "그 지급사유가 발생한 때로부터 14일 이내에 지급하지 아니하고"
  상급심이 수긍함: [s13] "원심 판시 범죄사실을 유죄로 인정한 것은 정당하다" -/
  f4 : w.paidWithin14 = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "퇴직 근로자들에 대한 임금이나 퇴직금 등의 청산을 위한 변제노력이 있었다거나 장래의 변제계획이 구체적으로 제시된 바 없고" -/
  a1 : ¬ w.bestEfforts
  /-- [원심 서울중앙지방법원 2005-11-16 선고 2005노377 · a100] 원문: "위 회사에서 근무하다가 퇴직한 근로자"
  상급심이 수긍함: [s13] "원심 판시 범죄사실을 유죄로 인정한 것은 정당하다" -/
  a2 : w.worker
  /-- [원심 서울중앙지방법원 2005-11-16 선고 2005노377 · a99] 원문: "영상음반소프트웨어 제작업을 경영하는 사용자인바"
  상급심이 수긍함: [s13] "원심 판시 범죄사실을 유죄로 인정한 것은 정당하다" -/
  a3 : Employer w
  /-- [원심 서울중앙지방법원 2005-11-16 선고 2005노377 · a101] 원문: "공소외 30에 대한 임금 3,970,380원과 퇴직금 4,296,760원을 비롯하여"
  상급심이 수긍함: [s13] "원심 판시 범죄사실을 유죄로 인정한 것은 정당하다" -/
  a4 : w.owed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Terminated w ∧ NonPayment w := by
  refine ⟨?_, nonPayment_since1981 w hf.f3 (by decide) (Or.inl hf.f4)⟩
  simp [Terminated, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20030430
    paidWithin14 := some false
    role := some .owner
    worker := True
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base, Employer, OutwardOwner, BusinessManager, ActualManager]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2005Do9230
