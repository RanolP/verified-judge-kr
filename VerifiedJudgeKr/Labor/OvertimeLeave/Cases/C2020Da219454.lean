import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-08-28 선고 2020다219454 (임금·임금·임금)

원문: precedent-kr `민사/대법원/대법원_2025-08-28_2020다219454_219461_219478.md` (sha256 `f33693850509e395…`).
문장 대장: `docs/overt56/ledger/2020다219454.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2020Da219454

namespace I1

/-!
## 쟁점 2020다219454-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s34] 원문: "위와 같은 봉급지급일수(근무일수) 조건에도 불구하고 소정근로의 대가로서 정기적, 일률적으로 지급하기로 정한 통상임금에 해당한다"

**미증명** (other): 순환: 소정근로의 대가인지(통상임금인지)가 이 쟁점의 다툼이고, 소정근로 대가성을 말하는 구절은 통상임금에 해당한다는 결론 문장뿐이다. 그 구절에서 forWork를 받으면 결론을 전제로 두는 것이 되어 받지 않았다. 지급 대상이 근로자 전부라는 것을 인정한 구절도 없어 일률성을 옮기지 않았다. 병행사건임을 말하는 인정사실 구절이 없어 새 법리의 적용도 옮기지 않았다. 정기성과 근무일수 조건이 소정근로일수를 넘지 않는다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "매년 3월, 6월, 9월, 12월에 지급기준액의 100%씩 합계 400%를 지급하되" -/
  f1 : w.schedule = some .periodic
  /-- [s30] 원문: "봉급지급일수가 15일 미만인 자’를 지급대상에서 제외하도록 정하였다" -/
  f2 : w.condDays = some 15

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "약 3개월 중 15일의 봉급지급일수(근무일수)는 소정근로를 온전하게 제공하는 근로자라면 충족할 수 있는 근무일수에 해당한다" -/
  a1 : ∀ s, w.schedDays = some s → 15 ≤ s

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Regular w ∧ ¬ OverSchedDays w := by
  refine ⟨hf.f1, ?_⟩
  rintro ⟨c, s, hc, hs, hlt⟩
  have h := ha.a1 s hs
  rw [hf.f2] at hc; cases hc; omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    condDays := some 15
    schedDays := some 60 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다219454-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s60] 원문: "최소지급분이 존재하는지에 관하여 필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 최소지급분이 있었다고 단정하기 어렵다고 하고 그 존부를 심리하게 했다. 당해 연도의 통상임금에서는 빼라고 했으나(s81), 임금이 어느 해의 것인지를 담을 어휘가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s48] 원문: "피고는 매년 전년도의 기관별 근무실적 등을 평가하여 기관별 등급과 지급률을 정한 후 당해 연도 4월 또는 6월 사이에 실적평가급을 지급하였다" -/
  f1 : w.schedule = some .periodic
  /-- [s48] 원문: "기관별 근무실적 등을 평가하여 기관별 등급과 지급률을 정한 후" -/
  f2 : w.performance = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    performance := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2020다219454-3 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s62] 원문: "최소 지급률을 초과하는 나머지 액수는 통상임금에 해당하지 아니한다는 부분의 경우, 그 이유 설시에 적절하지 않은 부분은 있으나, 원심의 이 부분 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s48] 원문: "기관별 근무실적 등을 평가하여 기관별 등급과 지급률을 정한 후" -/
  f1 : w.performance = some true
  /-- [s51] 원문: "해당 기관이 최하 등급을 받더라도, 최소한도의 일정 비율이나 금액을 지급한다는 취지의 규정이 없고" -/
  f2 : w.guaranteed = some false

theorem holding (w : World) (hf : Findings w) : ¬ Ordinary w := by
  exact not_ordinary_of_notForWork w (Or.inr (Or.inl ⟨hf.f1, hf.f2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performance := some true
    guaranteed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2020다219454-4 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s65] 원문: "위 수당들이 통상임금에 해당한다고 판단한 결론은 정당하다"

**미증명** (no_facts): 지급 시기와 소정근로 대가성에 관한 인정사실이 없다. "일정한 조건 또는 기준에 달한 모든 근로자에게 일률적으로 지급되고"(s64)는 기준이 무엇인지 적지 않은 원심의 판단이어서 지급 대상 사실로 옮기지 않았다.
-/

end I4

end VJK.Labor.OvertimeLeave.Cases.C2020Da219454
