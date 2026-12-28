import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-08-14 선고 2022다227114 (임금·임금)

원문: precedent-kr `민사/대법원/대법원_2025-08-14_2022다227114_227121.md` (sha256 `bb5f70c269c40c5c…`).
문장 대장: `docs/minwage6/ledger/2022다227114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2022Da227114

namespace I1

/-!
## 쟁점 2022다227114-1 — 검증용(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s24] 원문: "원심이 2009년 임금협정에 따른 1일 소정근로시간을 9시간이라고 판단한 것은 수긍하기 어렵고"

**미증명** (rule_gap): 규칙에는 임금협정이 기본근로시간과 가산임금을 주는 초과근로시간을 나누어 정했을 때 어느 것이 소정근로시간인지 정하는 법리(s26~s35)가 없다. 다툰 점이 바로 종전 협정의 시간이어서 priorDayMin을 390분으로 받으면 순환이다. HoursWrong은 합의의 무효를 요건으로 하는데 이 법원은 그 무효를 판단하지 않고 돌려보냈다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "소속 택시운전근로자들에게 미리 약정한 초과근로에 상응하는 돈을 지급하였다고" -/
  f1 : w.taxi = some true
  /-- [s10] 원문: "2010. 7. 1.부터 피고가 소재한 천안시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s22] 원문: "원고들의 소정근로시간은 1일 9시간으로 보아야 한다" -/
  f3 : w.assertedDayMin = some 540

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    assertedDayMin := some 540 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다227114-2 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 유효하다
[s32] 원문: "기본근로시간을 소정근로시간으로 정한 합의가 형식에 불과하다거나, 이 사건 특례조항 등 최저임금법 위반을 회피하기 위한 탈법행위라고 보기 어렵다"

**미증명** (other): 순환: ¬ ClauseVoid를 증명하려면 형식에 불과하지 않다(¬ w.sham)는 판단과 회피 목적이 없다(¬ w.evadePurpose)는 판단을 전제로 받아야 하는데, 둘 다 이 쟁점에서 다툰 점에 대한 결론이다. 초과근로시간 전부에 가산임금을 주기로 한 사실(s28, s31)을 옮길 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "소속 택시운전근로자들에게 미리 약정한 초과근로에 상응하는 돈을 지급하였다고" -/
  f1 : w.taxi = some true
  /-- [s10] 원문: "2010. 7. 1.부터 피고가 소재한 천안시 지역에 시행되어" -/
  f2 : w.region = some .city

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2022다227114-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "소정근로시간에 관한 법리를 오해하여 필요한 심리를 다하지 않음으로써"

**미증명** (court_undetermined): 이 법원은 원심의 전제(2009년 시간 9시간)가 틀렸다고만 했고, 2016년 이후 합의의 효력은 판단하지 않고 다시 심리하게 했다(s36~s38, s40).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "소속 택시운전근로자들에게 미리 약정한 초과근로에 상응하는 돈을 지급하였다고" -/
  f1 : w.taxi = some true
  /-- [s10] 원문: "2010. 7. 1.부터 피고가 소재한 천안시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s22] 원문: "원고들의 소정근로시간은 1일 9시간으로 보아야 한다" -/
  f3 : w.assertedDayMin = some 540

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    assertedDayMin := some 540 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.MinimumWage.Cases.C2022Da227114
