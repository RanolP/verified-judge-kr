import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2014-03-13 선고 2011다95519 (임금)

원문: precedent-kr `민사/대법원/대법원_2014-03-13_2011다95519.md` (sha256 `eb3e0f7e55aa26cc…`).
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

**미증명** (no_facts): 이 사건 해고가 무효라고 법원이 직접 인정하거나 판단한 구절이 없다. 부당해고라는 말은 일반 법리(s11~s13)와 배척된 피고 주장의 인용(s15)에만 나온다. 그래서 dismissalVoid를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "모두 해고기간을 포함한 2008년 및 2009년 출근율" -/
  f1 : w.absence = some .dismissal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.dismissalVoid → Counted w .attended := by
  exact fun h => .dismissalVoid hf.f1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .dismissal }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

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
