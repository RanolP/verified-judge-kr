import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대전지방법원 천안지원 2020-01-22 선고 2017가단105902 (임금)

원문: precedent-kr `민사/하급심/대전지방법원 천안지원_2020-01-22_2017가단105902.md` (sha256 `e449cb477e72957c…`).
문장 대장: `docs/minwage6/ledger/2017가단105902.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2017GaDan105902

namespace I1

/-!
## 쟁점 2017가단105902-1 — hold-out(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s44] 원문: "강행법규인 이 사건 특례조항 등의 적용을 피하기 위한 탈법행위로서 모두 무효이다"

**미증명** (other): 순환: 정액사납금제, 단축, 실제 변경 없음은 사실로 옮겼으나, 남는 요건인 최저임금법 적용 회피의 주된 목적(evadePurpose)은 이 쟁점에서 법원이 내린 평가 그 자체라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고에게 고용되어 재직하고 있거나 퇴직한 택시운전근로자들이다" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "이른바 ‘정액사납금제’ 형태의 임금을 지급받고 있었다" -/
  f2 : w.fixedQuota = some true
  /-- [s19] 원문: "취업규칙을 개정하여 소정근로시간을 1일 4시간으로 단축하였고" -/
  f3 : w.shortened = some true
  /-- [s20] 원문: "위와 같이 소정근로시간이 변경되어 오는 동안 실제 근무형태나 운행시간의 변경은 없었다" -/
  f4 : w.noRealChange = some true
  /-- [s16] 원문: "소정근로시간을 1일 6시간으로 합의하였다" -/
  f5 : w.priorDayMin = some 360
  /-- [s17] 원문: "피고가 소재한 아산시 지역에 시행되어" -/
  f6 : w.region = some .city

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    fixedQuota := some true
    shortened := some true
    noRealChange := some true
    priorDayMin := some 360
    region := some .city }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017가단105902-2 — hold-out(사후 검증)

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s45] 원문: "소정근로시간이 단축되기 이전인 2008년 임금협정 상의 소정근로시간을 기준으로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "소정근로시간을 1일 6시간으로 합의하였다(2008년 임금협정 제5조)" -/
  f1 : w.priorDayMin = some 360
  /-- [s46] 원문: "2008년 임금협정 상의 소정근로시간인 1일 6시간을 곱하여" -/
  f2 : w.assertedDayMin = some 360

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "강행법규인 이 사건 특례조항 등의 적용을 피하기 위한 탈법행위로서 모두 무효이다" -/
  a1 : ClauseVoid w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.special → HoursConfirmed w := by
  exact fun hs => ⟨ha.a1, hs, Or.inl ⟨360, by rw [fallbackDayMin, hf.f1]; rfl, hf.f2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDayMin := some 360
    assertedDayMin := some 360
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨Or.inl trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017가단105902-3 — hold-out(사후 검증)

법원의 결론: 최저임금액에 미달한다(차액을 지급할 의무가 있다)
[s48] 원문: "비교대상임금액이 없어 최저임금액 전액이 부족액이 되므로, 피고는 원고들에게 각 최저임금액 전액 및 미지급한 연차수당을 지급하여야 할 것인바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "나머지를 가져가는 외에, 유류비용을 지급받거나 별도로 정기급 또는 상여금, 수당 기타 명목의 임금을 피고로부터 지급받은 적은 없다" -/
  f1 : w.onlyOutput = some true
  /-- [s10] 원문: "택시운전근로자들이다" -/
  f2 : w.taxi = some true
  /-- [s17] 원문: "피고가 소재한 아산시 지역에 시행되어" -/
  f3 : w.region = some .city
  /-- [s14] 원문: "2014. 4. ~ 2015. 3." -/
  f4 : ∃ d : Nat, w.workFrom = some d ∧ 20140401 ≤ d
  /-- [s10] 원문: "피고에게 고용되어 재직하고 있거나 퇴직한 택시운전근로자들이다" -/
  f5 : w.employed = some true

theorem holding (w : World) (hf : Findings w) : OwesGap w ∧ NoCountable w := by
  obtain ⟨d, hd, hb⟩ := hf.f4
  have hn : NoCountable w := Or.inr ⟨hf.f1, hf.f2, _, d, hf.f3, hd, Nat.le_trans (by decide) hb⟩
  exact ⟨⟨Or.inl hf.f5, Or.inl hn⟩, hn⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyOutput := some true
    taxi := some true
    region := some .city
    workFrom := some 20140411
    employed := some true }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨20140411, rfl, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.MinimumWage.Cases.C2017GaDan105902
