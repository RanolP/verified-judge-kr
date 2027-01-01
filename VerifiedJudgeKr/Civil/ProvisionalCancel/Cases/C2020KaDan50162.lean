import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대전지방법원 논산지원 2020-06-29 선고 2020카단50162 (가압류취소)

원문: precedent-kr `민사/하급심/대전지방법원 논산지원_2020-06-29_2020카단50162.md` (sha256 `1074918a2b9a92b7…`).
문장 대장: `docs/prov288/ledger/2020카단50162.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2020KaDan50162

namespace I1

/-!
## 쟁점 2020카단50162-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s30] 원문: "이 사건 가압류결정은 취소되어야 한다"

**미증명** (rule_conflict): 대법원 2020마7039가 이 결정을 유지한 원심(2020라10361)을 제288조 제1항 제3호에 관한 법리오해로 파기했다. 규칙은 그 대법원 결정에 따라 집행 전에 본안의 소가 제기되었으면 본안 미제소 사유가 없다고 하므로, 한아름금고가 2000. 11. 7. 제기해 2001. 3. 29. 확정된 소를 본안의 소로 보면 법원과 반대 결론이 나온다. 이 법원은 그 소가 가압류 전에 있었고 당사자도 달라 본안의 소로 볼 수 없다고 했다. 그 점이 다툼이므로 '3년간 본안의 소를 제기하지 않았다'를 전제로 받으면 순환이다. 제소기간이 3년이라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "민사집행법 제288조 제1항 제3호에 따라 이 사건 가압류결정은 취소되어야 한다" -/
  f1 : w.ground = some .noSuit
  /-- [s15] 원문: "2005. 8. 29. 이 사건 부동산에 관하여 대전지방법원 논산지원 2005. 8. 29. 접수 제25461호로 가압류 기입등기" -/
  f2 : w.start = some (.executed 20050829)
  /-- [s15] 원문: "2005. 8. 26. 신청외 2를 상대로 이 사건 부동산에 대한 주문 제1항 기재 가압류결정" -/
  f3 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : suitYears w 20050829 = 3 := by
  exact suitYears_three w (by decide) hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.executed 20050829)
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020카단50162-2 — 검증용(사후 검증)

법원의 결론: 신청할 자격이 있다
[s26] 원문: "신청인들과 같은 가압류목적물에 대한 이해관계인은 가압류채권자가 가압류집행 후 3년간 본안의 소를 제기하지 아니하였음을 들며 가압류결정의 취소를 구할 수 있다"

이 판결이 스스로 세운 법리로 증명함: erased_not_moot
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "신청인 1 내지 4에게 2018. 9. 19. 매매를 원인으로 같은 법원 2018. 11. 13. 접수 제30493 내지 제30496호로 각 1/4 지분에 관하여 소유권이전등기를 마쳐 주었다" -/
  f1 : w.applicant = some .transferee
  /-- [s26] 원문: "가압류결정의 취소를 구할 수 있다(민사집행법 제288조 제1항 후문 참조). 이 사건 신청은" -/
  f2 : w.remedy = some .cancel
  /-- [s26] 원문: "가압류집행 후 3년간 본안의 소를 제기하지 아니하였음을 들며" -/
  f3 : w.ground = some .noSuit

theorem holding (w : World) (hf : Findings w) : Standing w := by
  simp [Standing, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applicant := some .transferee
    remedy := some .cancel
    ground := some .noSuit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2020카단50162-3 — 검증용(사후 검증)

법원의 결론: 취소를 구할 이익이 있다
[s26] 원문: "이 사건 신청은 적법하다"

이 판결이 스스로 세운 법리로 증명함: erased_not_moot
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 본등기로 인하여 2005. 10. 24. 이 사건 가압류등기에 대한 직권말소등기가 마쳐졌다" -/
  f1 : w.stage = some .erasedByRegistrar

theorem holding (w : World) (hf : Findings w) : ¬ StageMoots w := by
  simp [StageMoots, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some .erasedByRegistrar }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.ProvisionalCancel.Cases.C2020KaDan50162
