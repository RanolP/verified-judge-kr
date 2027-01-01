import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-11-06 선고 2024다229794 (임금)

원문: precedent-kr `민사/대법원/대법원_2025-11-06_2024다229794.md` (sha256 `d64415c33aa02659…`).
문장 대장: `docs/minwage6/ledger/2024다229794.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2024Da229794

namespace I1

/-!
## 쟁점 2024다229794-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s38] 원문: "강행법규인 최저임금법상 특례조항 등의 적용을 잠탈하기 위한 탈법행위로서 무효라고 볼 여지가 크다"

**미증명** (court_undetermined): 무효로 볼 여지가 크다고만 하고 필요한 심리를 다하지 않았다며 환송했다(s38, s45). 회피 목적·불일치에 관한 설시(s35, s36)는 다툰 평가라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들은 피고와 근로계약을 체결하고 택시운전근로자로 근무하였다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s16] 원문: "2010. 7. 1.부터 피고가 소재한 구미시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s12] 원문: "이른바 정액사납금제 형태로 임금을 지급받았다" -/
  f3 : w.fixedQuota = some true
  /-- [s39] 원문: "1인 1차제 근무형태를 새로이 도입하였다" -/
  f4 : w.firstSetAfter = some true
  /-- [s40] 원문: "1인 1차제의 소정근로시간에 관하여 정하지 않았으므로" -/
  f5 : w.noPrior = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    firstSetAfter := some true
    noPrior := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다229794-2 — 보정용

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s53] 원문: "원심의 판단에 상고이유 주장과 같이 소정근로시간 단축 합의의 효력 등에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (other): 순환: 단축 합의가 탈법행위로 무효인지가 이 쟁점에서 다툰 판단이다. 회피 목적·불일치·실제 변경 없음은 그 결론을 이루는 평가라 받지 않았고, 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들은 피고와 근로계약을 체결하고 택시운전근로자로 근무하였다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s16] 원문: "2010. 7. 1.부터 피고가 소재한 구미시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s12] 원문: "이른바 정액사납금제 형태로 임금을 지급받았다" -/
  f3 : w.fixedQuota = some true
  /-- [s52] 원문: "격일제 근무형태의 소정근로시간을 단축한 부분" -/
  f4 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2024다229794-3 — 보정용

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s65] 원문: "1일 8시간의 범위를 초과하는 부분은 특별한 사정이 없는 한 최저임금 지급 대상 시간인 소정근로시간에 포함되지 않는다고 보아야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "격일제 근무형태의 1일 근로시간을 기본근로 8시간에 8시간의 연장근로(그중 2시간은 야간근로와 중복된다)를 합한 16시간으로 정하였다" -/
  f1 : w.priorDayMin = some 960
  /-- [s74] 원문: "격일제 근로자의 1일 소정근로시간을 2004년 임금협정에서 정한 근로시간인 1일 16시간으로 보고" -/
  f2 : w.assertedDayMin = some 960

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s65] 원문: "이 사건 소정근로시간 합의 중 소정근로시간 단축 부분이 무효인 이상" -/
  a1 : ClauseVoid w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.special → HoursWrong w ∧ fallbackDayMin w = some 480 := by
  have h : fallbackDayMin w = some 480 := by rw [fallbackDayMin, hf.f1]; rfl
  exact fun hs => ⟨⟨ha.a1, hs, Or.inl ⟨480, 960, h, hf.f2, by decide⟩⟩, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDayMin := some 960
    assertedDayMin := some 960
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2024다229794-4 — 보정용

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s73] 원문: "원고들이 만근일을 초과하여 근로한 날의 근로시간은 최저임금 지급 대상 시간에 포함되지 않는다고 볼 여지가 크다"

**미증명** (other): 순환: 만근일 13일이 월 소정근로일인지가 다툰 점이다(s72, s73). 사실로 인정된 것은 임금산정표가 월 13일 근무를 전제했다는 것(s70)과 근로계약이 "월간 기준근무일수"를 13일로 했다는 것(s71)이다. "소정근로일수"라고 정했다는 구절은 없고 그 해석이 곧 결론이어서 hourKind = .extraDay로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들은 피고와 근로계약을 체결하고 택시운전근로자로 근무하였다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s16] 원문: "2010. 7. 1.부터 피고가 소재한 구미시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s12] 원문: "이른바 정액사납금제 형태로 임금을 지급받았다" -/
  f3 : w.fixedQuota = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2024Da229794
