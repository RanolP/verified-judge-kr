import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-10-30 선고 2021다225074 (임금·사납금[소정근로시간 합의 효력이 부정되는 경우에 적용할 소정근로시간을 확정하는 방법이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-10-30_2021다225074_225081.md` (sha256 `f2c21fe9f5820819…`).
문장 대장: `docs/minwage6/ledger/2021다225074.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2021Da225074

namespace I1

/-!
## 쟁점 2021다225074-1 — 보정용

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s33] 원문: "이 사건 소정근로시간 합의가 이 사건 특례조항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효라는 원심의 결론은 정당하다"

**미증명** (other): 순환: 회피 목적과 실제 근로시간과의 불일치(또는 실제 변경 없음)는 이 쟁점에서 다툰 평가이고 결론 자체다. 정액사납금제와 단축 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고의 택시운전근로자로 근무 중이거나 근무하다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s18] 원문: "2010. 7. 1.부터 ○○시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s14] 원문: "이른바 정액사납금제 형태로 임금을 지급받았다" -/
  f3 : w.fixedQuota = some true
  /-- [s21] 원문: "격일제 근무형태의 1일 소정근로시간을 3시간 30분으로 단축하였다" -/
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

end I1

namespace I2

/-!
## 쟁점 2021다225074-2 — 보정용

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s65] 원문: "격일제 근무형태에 있어 최저임금 지급 대상 시간인 1일 소정근로시간은 8시간으로 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: fallback_cap, fallback_prior
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "격일제 근무형태의 1일 근로시간을 16시간, 만근일을 13일(2월은 12일)로 정하였다" -/
  f1 : w.priorDayMin = some 960
  /-- [s66] 원문: "격일제 근무형태의 최저임금 지급 대상 시간을 1일 10시간으로 보아" -/
  f2 : w.assertedDayMin = some 600

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "이 사건 소정근로시간 합의가 이 사건 특례조항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효" -/
  a1 : ClauseVoid w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.special → HoursWrong w ∧ fallbackDayMin w = some 480 := by
  have h : fallbackDayMin w = some 480 := by rw [fallbackDayMin, hf.f1]; rfl
  exact fun hs => ⟨⟨ha.a1, hs, Or.inl ⟨480, 600, h, hf.f2, by decide⟩⟩, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDayMin := some 960
    assertedDayMin := some 600
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다225074-3 — 보정용

법원의 결론: 유효한 종전 정함이 없어 법원이 당사자의 의사를 보충해 소정근로시간을 확정해야 한다
[s86] 원문: "근로관계 당사자들의 의사를 보충하는 방법으로 1인 1차제의 유효한 소정근로시간을 확정하여야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s86] 원문: "종전의 2004년 임금협정과 2007년 단체협약은 1인 1차제의 소정근로시간에 관하여 정하지 않았으므로" -/
  f1 : w.noPrior = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "이 사건 소정근로시간 합의가 이 사건 특례조항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효" -/
  a1 : ClauseVoid w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SupplementNeeded w := by
  exact ⟨ha.a1, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sham := True
    noPrior := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2021다225074-4 — 보정용

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s125] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 신의칙, 소정근로시간 약정이 무효인 경우 잔여 부분의 효력 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 규칙에 신의칙에 관한 술어와 목표가 없다. 신의칙에 반하지 않는다는 평가는 이 쟁점의 결론이기도 해서 받을 수 없다.
-/

end I4

end VJK.Labor.MinimumWage.Cases.C2021Da225074
