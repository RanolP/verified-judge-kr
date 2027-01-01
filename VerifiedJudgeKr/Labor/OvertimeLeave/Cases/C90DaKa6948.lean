import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1990-11-09 선고 90다카6948 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1990-11-09_90다카6948.md` (sha256 `3ef6d45c9ea4ab1b…`).
문장 대장: `docs/overt56/ledger/90다카6948.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C90DaKa6948

namespace I1

/-!
## 쟁점 90다카6948-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s12] 원문: "원심의 위와 같은 판단은 근로기준법시행령 제31조에서 정의된 통상임금의 개념과 그 산정의 기초가 되는 임금의 범위에 관한 해석상 정당한 것이라고 할 수 있을"

이 판결이 스스로 세운 법리로 증명함: varies_actual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "월 출근공수에 따라 차등을 둔 소정의 연탄 장수를 현금으로 환산한 액수의 연료수당" -/
  f1 : w.variesWithActual = some true
  /-- [s3] 원문: "서울고등법원 1990.1.24. 선고" -/
  f2 : w.lowerRuling = some 19900124
  /-- [s12] 원문: "정당한 것이라고 할 수 있을 뿐만 아니라" -/
  f3 : w.parallel = some false

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨Or.inr ⟨_, hf.f2, by decide⟩, hf.f3⟩, Or.inr (Or.inr (Or.inr hf.f1))⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    lowerRuling := some 19900124
    parallel := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90다카6948-2 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s12] 원문: "원심의 위와 같은 판단은 근로기준법시행령 제31조에서 정의된 통상임금의 개념과 그 산정의 기초가 되는 임금의 범위에 관한 해석상 정당한 것이라고 할 수 있을"

이 판결이 스스로 세운 법리로 증명함: varies_actual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "월 출근공수에 따라 차등을 둔 소정의 출근장려수당을 지급하되 월 14공수 이하 출근자에게는 위 수당을 지급치 아니하도록 정하고 있는 사실" -/
  f1 : w.variesWithActual = some true
  /-- [s3] 원문: "서울고등법원 1990.1.24. 선고" -/
  f2 : w.lowerRuling = some 19900124
  /-- [s12] 원문: "정당한 것이라고 할 수 있을 뿐만 아니라" -/
  f3 : w.parallel = some false

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨Or.inr ⟨_, hf.f2, by decide⟩, hf.f3⟩, Or.inr (Or.inr (Or.inr hf.f1))⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    lowerRuling := some 19900124
    parallel := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 90다카6948-3 — hold-out(사후 검증)

법원의 결론: 월의 통상임금 산정 기준시간 수를 정했다
[s14] 원문: "이는 근로기준법시행령 제31조 제2항에 따른 것으로서 정당하다고 할 것이므로"

**미증명** (no_facts): 1주의 소정근로시간과 유급 처리 시간을 말하는 구절이 없다. 판결문에는 환산식 "(사택수당액 /6 x (365/12))"만 있고 6이 1일 근로시간이라는 설명도, 월 기준시간 수의 값도 없다. 다툼이 된 환산식에서 주당 42시간을 거꾸로 만들면 순환이다.
-/

end I3

end VJK.Labor.OvertimeLeave.Cases.C90DaKa6948
