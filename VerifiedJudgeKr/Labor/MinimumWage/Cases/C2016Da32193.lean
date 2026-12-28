import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2017-02-15 선고 2016다32193 (임금등)

원문: precedent-kr `민사/대법원/대법원_2017-02-15_2016다32193.md` (sha256 `8d9621ccbcf83e55…`).
문장 대장: `docs/minwage6/ledger/2016다32193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2016Da32193

namespace I1

/-!
## 쟁점 2016다32193-1 — 보정용

법원의 결론: 차액 청구를 막는 약정으로서 효력이 없다
[s48] 원문: "○○교통 노동조합이 이 사건 변경협약만으로 그에 관한 권리를 포기하는 처분행위를 할 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: waiver_union
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "‘이 사건 변경협약이 소급 적용됨에 따라 그동안 최저임금 이상의 임금이 지급되었음’을 노사가 합의한 것" -/
  f1 : w.waiver = some .unionWaivesAccrued
  /-- [s48] 원문: "위 원고들의 개별적인 동의나 수권을 받지 아니한 이상" -/
  f2 : w.waiver = some .unionWaivesAccrued

theorem holding (w : World) (hf : Findings w) : WaiverVoid w := by
  have _ := hf.f1
  exact Or.inr (Or.inr (Or.inl hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waiver := some .unionWaivesAccrued }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016다32193-2 — 보정용

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s53] 원문: "원고들의 청구를 신의성실의 원칙에 반하는 권리행사로 보기 어렵고"

**미증명** (other): 순환: 신의칙 위반인지가 다툰 점이고, 법원은 신의 공여가 없었다는 등 여러 사정을 종합해 평가했다. 그 평가를 전제로 받으면 결론을 되풀이한다. 규칙에도 신의칙의 어휘와 목표(claimAllowed)가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소속 택시운전근로자로 하여금 1일 총 운송수입금 중 일정액을 피고에게 납부하게 하고 이를 제외한 나머지 운송수입금" -/
  f1 : w.fixedQuota = some true
  /-- [s10] 원문: "경주시에서 일반택시운송사업을 영위하는" -/
  f2 : w.region = some .city
  /-- [s10] 원문: "소속 택시운전근로자로 하여금" -/
  f3 : w.taxi = some true
  /-- [s11] 원문: "소정근로시간은 ‘1일 7시간 20분" -/
  f4 : w.priorDayMin = some 440
  /-- [s18] 원문: "소정근로시간은 기존보다 단축된 ‘1일 3시간 20분" -/
  f5 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedQuota := some true
    region := some .city
    taxi := some true
    priorDayMin := some 440
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2016Da32193
