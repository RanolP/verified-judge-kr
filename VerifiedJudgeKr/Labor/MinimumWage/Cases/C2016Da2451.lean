import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2019-04-18 선고 2016다2451 (임금(변경된 취업규칙상 소정근로시간 단축 조항이 탈법행위로 무효인지에 관한 사건))

원문: precedent-kr `민사/대법원/대법원_2019-04-18_2016다2451.md` (sha256 `23f892e2fa7acb81…`).
원심: 의정부지방법원 2015-12-24 선고 2014나4850, precedent-kr `민사/하급심/의정부지방법원_2015-12-24_2014나4850.md` (sha256 `64c3c8f7b551fb10…`).
문장 대장: `docs/minwage6/ledger/2016다2451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2016Da2451

namespace I1

/-!
## 쟁점 2016다2451-1 — 보정용

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s73] 원문: "강행법규인 이 사건 특례조항 등의 적용을 잠탈하기 위한 탈법행위로서 무효이다"

**미증명** (other): 순환: 정액사납금제, 단축, 실제 변경 없음은 옮겼으나, 남은 요건인 회피 목적(w.evadePurpose)이 바로 다툰 점에 대한 법원의 평가다(s73). 이를 전제로 받으면 결론을 되풀이한다. 이 판결은 규칙 clause_void_cut의 출처이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고들은 피고에 고용되어 격일제 근무를 하는 택시운전근로자들이다" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "2010. 7. 1.부터 피고가 소재한 파주시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s10] 원문: "운송수입금 중 일정액만 사납금 명목으로 피고에게 납부하고 이를 제외한 나머지 운송수입금" -/
  f3 : w.fixedQuota = some true
  /-- [s13] 원문: "소정근로시간을 순차로 단축하였다" -/
  f4 : w.shortened = some true
  /-- [s13] 원문: "실제 근무형태나 운행시간의 변경이 없음에도" -/
  f5 : w.noRealChange = some true
  /-- [원심 의정부지방법원 2015-12-24 선고 2014나4850 · a14] 원문: "2010. 7. 1.부터 2010. 12. 31.까지 격일제로 근무하였다"
  상급심에서 파기·배척되지 않음: 피고의 상고이유는 취업규칙 조항의 효력을 다툰 것이고, 대법원은 원심판단에 잘못이 없다고 하였다(s74). -/
  f6 : w.workFrom = some 20100701
  /-- [원심 의정부지방법원 2015-12-24 선고 2014나4850 · a14] 원문: "2010. 7. 1.부터 2010. 12. 31.까지 격일제로 근무하였다"
  상급심에서 파기·배척되지 않음: 피고의 상고이유는 취업규칙 조항의 효력을 다툰 것이고, 대법원은 원심판단에 잘못이 없다고 하였다(s74). -/
  f7 : w.workTo = some 20101231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    shortened := some true
    noRealChange := some true
    workFrom := some 20100701
    workTo := some 20101231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016다2451-2 — 보정용

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s74] 원문: "종전 취업규칙상 소정근로시간을 기준으로 최저임금 미달액을 계산한 원심판단에"

**미증명** (vocab_gap): 법원이 적용한 것은 격일제 월 13일 만근 기준의 월 209시간이다(s13, a15, a37). World에는 1일 시간만 있다. 종전 취업규칙에 1일 8시간이라는 문언이 있으나(a15) 격일제 월 13일에 8시간이면 104시간이어서 209시간과 맞지 않으므로, 격일제에 관한 1일 시간이라고 볼 수 없어 priorDayMin으로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고들은 피고에 고용되어 격일제 근무를 하는 택시운전근로자들이다" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "2010. 7. 1.부터 피고가 소재한 파주시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s10] 원문: "운송수입금 중 일정액만 사납금 명목으로 피고에게 납부하고 이를 제외한 나머지 운송수입금" -/
  f3 : w.fixedQuota = some true
  /-- [s13] 원문: "소정근로시간을 순차로 단축하였다" -/
  f4 : w.shortened = some true
  /-- [s13] 원문: "실제 근무형태나 운행시간의 변경이 없음에도" -/
  f5 : w.noRealChange = some true
  /-- [원심 의정부지방법원 2015-12-24 선고 2014나4850 · a14] 원문: "2010. 7. 1.부터 2010. 12. 31.까지 격일제로 근무하였다"
  상급심에서 파기·배척되지 않음: 피고의 상고이유는 취업규칙 조항의 효력을 다툰 것이고, 대법원은 원심판단에 잘못이 없다고 하였다(s74). -/
  f6 : w.workFrom = some 20100701
  /-- [원심 의정부지방법원 2015-12-24 선고 2014나4850 · a14] 원문: "2010. 7. 1.부터 2010. 12. 31.까지 격일제로 근무하였다"
  상급심에서 파기·배척되지 않음: 피고의 상고이유는 취업규칙 조항의 효력을 다툰 것이고, 대법원은 원심판단에 잘못이 없다고 하였다(s74). -/
  f7 : w.workTo = some 20101231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s73] 원문: "탈법행위로서 무효이다" -/
  a1 : ClauseVoid w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    shortened := some true
    noRealChange := some true
    workFrom := some 20100701
    workTo := some 20101231
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2016Da2451
