import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2026-09-03 선고 2024다206043 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_2026-09-03_2024다206043.md` (sha256 `13ce702f7483492e…`).
문장 대장: `docs/overt56/ledger/2024다206043.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2024Da206043

namespace I1

/-!
## 쟁점 2024다206043-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "퇴직 전 마지막 1년간의 근로에 따른 연차휴가 25일을 사용할 권리가 각 퇴직일에 실제로 발생하였다고 볼 여지가 있다"

**미증명** (court_undetermined): 대법원은 휴가권이 퇴직일에 발생하는 것으로 정했다고 볼 여지가 있다고만 하고, 그런 취업규칙·노동관행이 있었는지 더 심리하라며 파기환송했다(s23, s28).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "전년도 7. 1.부터 당해 연도 6. 30.까지의 근무에 따른 연차휴가" -/
  f1 : w.yearEnd = some 20190630
  /-- [s14] 원문: "원고 1은 2019. 6. 30." -/
  f2 : w.endDate = some 20190630
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.outlasted = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EndedByYearEnd w := by
  exact Or.inr ⟨by simp [hf.f3], _, _, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yearEnd := some 20190630
    endDate := some 20190630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다206043-2 — 검증용(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(제60조 제1항)이 생기지 않았다
[s30] 원문: "원고 2의 미사용 연차휴가 일수를 25일로 본 원심의 판단에 상고이유 주장과 같이 연차휴가를 사용할 권리의 발생 시기에 관한 법리를 오해하거나 필요한 심리를 다하지 아니한 잘못이 없다"

**미증명** (other): 순환: 남는 요건은 휴가권 발생 시기를 앞당겨 정한 것이 없다는 점(earlierAccrual)인데, 이것이 바로 다툰 점이고 근거 구절은 원고 2가 설명자료의 경우에 해당하지 않는다는 법원의 답(s29)뿐이다. 판결문에 발생 시기에 관한 정함이 나오므로 "표기 없음"으로도 둘 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "전년도 7. 1.부터 당해 연도 6. 30.까지의 근무에 따른 연차휴가" -/
  f1 : w.yearEnd = some 20200630
  /-- [s14] 원문: "원고 2는 2019. 12. 31." -/
  f2 : w.endDate = some 20191231
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.outlasted = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EndedByYearEnd w := by
  exact Or.inr ⟨by simp [hf.f3], _, _, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yearEnd := some 20200630
    endDate := some 20191231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2024다206043-3 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s10] 원문: "공로연수수당, 성과연봉이 통상임금에 포함된다고 판단하였다"

**미증명** (no_facts): 지급 대상, 지급 시기, 지급 조건을 인정한 구절이 없다("판시와 같은 이유로"라고만 적었다).
-/

end I3

end VJK.Labor.OvertimeLeave.Cases.C2024Da206043
