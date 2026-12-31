import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2014-03-13 선고 2011다95519 (임금)

원문: precedent-kr `민사/대법원/대법원_2014-03-13_2011다95519.md` (sha256 `eb3e0f7e55aa26cc…`).
원심: 제주지방법원 2011-10-05 선고 2011나1392, precedent-kr `민사/하급심/제주지방법원_2011-10-05_2011나1392.md` (sha256 `af8707dea835c379…`).
제1심: 제주지방법원 2011-05-20 선고 2010가단19722, precedent-kr `민사/하급심/제주지방법원_2011-05-20_2010가단19722.md` (sha256 `2130f5aef23f27e0…`).
문장 대장: `docs/overt56/ledger/2011다95519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2011Da95519

namespace I1

/-!
## 쟁점 2011다95519-1 — 보정용

법원의 결론: 그 기간은 출근한 것으로 본다
[s16] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: void_dismissal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "모두 해고기간을 포함한 2008년 및 2009년 출근율" -/
  f1 : w.absence = some .dismissal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [제1심 제주지방법원 2011-05-20 선고 2010가단19722 · b34] 원문: "피고가 원고들에 대하여 한 이 사건 각 해고는 모두 무효이고"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했다(a19). 상고이유는 부당해고기간이 1년 전부일 때 연차휴가가 생기는지와 통상임금 합의의 효력이었고(s15, s21), 해고가 무효라는 판단은 다투어지지 않았고 파기되지 않았다. -/
  a1 : w.dismissalVoid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Counted w .attended := by
  exact .dismissalVoid hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .dismissal
    dismissalVoid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다95519-2 — 보정용

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s14] 원문: "원고들에게는 근로기준법 제60조, 단체협약 제25조에 따라 법정 연차유급휴가 일수가 모두 발생하였다"

**미증명** (other): 순환: 출근율이 80% 이상이라는 구절(s14)은 해고기간을 출근일수에 넣은 값이고, 그렇게 넣어도 되는지가 이 사건에서 다툰 점이다. 이 값을 attendedAtLeast로 받지 않았다. 휴가를 쓰지 않았다는 구절과 근로관계의 존속을 따로 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "근로기준법 제60조, 단체협약 제25조에 따라" -/
  f1 : w.leaveLaw = some .act6974

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leaveLaw := some .act6974 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011다95519-3 — 보정용

법원의 결론: 그 임금은 통상임금에 해당한다
[s21] 원문: "통상임금에서 조정수당, 판매수당, 가계안정비 등을 제외하기로 한 이 사건 단체협약은 근로기준법에 위반되어 무효라고 판단하고"

**미증명** (no_facts): 조정수당·판매수당·가계안정비의 지급 대상·지급 시기·지급 조건을 적은 구절이 없다. 규칙은 통상임금에서 빼기로 한 합의가 결론에 영향이 없다고 보지만, 그 수당들이 소정근로 대가성·정기성·일률성·고정성을 갖췄다는 사실이 판결문에 없다.
-/

end I3

end VJK.Labor.OvertimeLeave.Cases.C2011Da95519
