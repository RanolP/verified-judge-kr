import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2013-11-28 선고 2011두29083 (급여제한소급적용환수처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2013-11-28_2011두29083.md` (sha256 `3ae7409afb308fca…`).
원심: 서울고등법원 2011-10-13 선고 2011누13462, precedent-kr `일반행정/하급심/서울고등법원_2011-10-13_2011누13462.md` (sha256 `df60f97c38155733…`).
문장 대장: `docs/opens65/ledger/2011두29083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2011Du29083

namespace I1

/-!
## 쟁점 2011두29083-1 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 없다
[s10] 원문: "이 사건 부칙조항을 적용한 이 사건 환수처분은 위법하므로 취소되어야 한다"

이 판결이 스스로 세운 법리로 증명함: struck_reaches_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a29] 원문: "이 사건 법률조항 및 부칙조항에 따라 2010. 1. 20. 원고들에 대하여"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f1 : w.scheme = some .civil
  /-- [s9] 원문: "원고들이 2009년에 지급받은 퇴직급여의 1/2 상당액을 환수하는 처분" -/
  f2 : w.part = some .whole
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a29] 원문: "이 사건 법률조항 및 부칙조항에 따라"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f3 : w.reason = some .sentence
  /-- [s9] 원문: "2009년에 지급받은 퇴직급여의 1/2 상당액을 환수" -/
  f4 : ∃ a b, w.dueFrom = some a ∧ w.dueTo = some (.until_ b) ∧ 200901 ≤ a ∧ a ≤ b ∧ b ≤ 200912
  /-- [s9] 원문: "위헌결정 이전에 이 사건 부칙조항이 재판의 전제가 되어 법원에 계속되어 있었음을 알 수 있으므로" -/
  f5 : w.suitStage = some .pending

theorem holding (w : World) (hf : Findings w) : NowhereReduced w := by
  obtain ⟨a, b, ha, hb, h1, h2, h3⟩ := hf.f4
  exact nowhereReduced_2009 w hf.f5 hf.f3 (by simp [Governs, hf.f1, hf.f2]) ha hb h1 h2 h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    part := some .whole
    reason := some .sentence
    dueFrom := some 200901
    dueTo := some (.until_ 200912)
    suitStage := some .pending }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두29083-2 — 보정용

법원의 결론: 급여 감액사유에 해당한다
[s22] 원문: "원고들에 대하여는 이 사건 예외사유를 적용할 수 없다고 봄이 상당하다"

**미증명** (other): 순환: 재량의 폭이 커서 상관의 명령에 따르다가 한 과실로 볼 수 없다는 평가가 바로 다툰 점이고, 규칙에는 이를 사실(s17-s20)에서 끌어내는 길이 없다. 그 평가를 뺀 나머지 요건이 모두 갖추어졌다는 것만 부분증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a29] 원문: "이 사건 법률조항 및 부칙조항에 따라 2010. 1. 20. 원고들에 대하여"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f1 : w.scheme = some .civil ∧ w.reason = some .sentence
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a12] 원문: "원고 1은 1971. 8. 15. 공무원으로 임용되어 2004. 7. 23.부터 상주시청 ○○○○국장으로 근무하였고, 원고 2는 1982. 10. 15. 공무원으로 임용되어"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f2 : ∃ h, w.hiredOn = some h ∧ h ≤ 19821015
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a17] 원문: "원고들은 위 판결이 확정된 2006. 10. 26. 당연퇴직하였고"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f3 : w.exit = some (.byLaw 20061026) ∧ w.finalOn = some 20061026
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a16] 원문: "금고 1년에 집행유예 2년을 선고하였으며"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f4 : w.penalty = some .imprisonment
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a16] 원문: "원고들 등의 업무상과실로 인하여 이 사건 사고가 발생하였다"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f5 : ∃ cs, w.crimes = some cs ∧ cs ≠ [] ∧ ∀ c ∈ cs, c.fault = .negligentOnDuty
  /-- [원심 서울고등법원 2011-10-13 선고 2011누13462 · a15] 원문: "이 사건 가요콘서트 공연일인 2005. 10. 3. 17:40경"
  상급심에서 파기·배척되지 않음: 상고심은 부칙의 위헌과 상관 명령 예외의 평가만 다루었고, 처분의 경위로 인정된 이 사실은 다투거나 파기하지 않았다. -/
  f6 : ∃ cs, w.crimes = some cs ∧ ∀ c ∈ cs, ∃ a b, c.time = .dated a b ∧ a ≤ 20051003 ∧ 20051003 ≤ b

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    reason := some .sentence
    hiredOn := some 19710815
    exit := some (.byLaw 20061026)
    finalOn := some 20061026
    penalty := some .imprisonment
    crimes := some [⟨.dated 20051003 20051003, .negligentOnDuty, false⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ⟨_, rfl, ?_⟩⟩ <;> simp [model, World.base]
  exact ⟨_, _, ⟨rfl, rfl⟩, by decide, by decide⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2011Du29083
