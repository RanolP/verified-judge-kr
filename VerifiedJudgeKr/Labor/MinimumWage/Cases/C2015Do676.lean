import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2019-05-10 선고 2015도676 (최저임금법위반(변경된 취업규칙상 소정근로시간 단축 조항이 탈법행위로 무효인 경우, 사용자의 최저임금법위반죄의 고의 인정 여부에 관한 사건))

원문: precedent-kr `형사/대법원/대법원_2019-05-10_2015도676.md` (sha256 `812b642df6476ee2…`).
문장 대장: `docs/minwage6/ledger/2015도676.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2015Do676

namespace I1

/-!
## 쟁점 2015도676-1 — 보정용

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s23] 원문: "제1차 취업규칙 및 제2차 취업규칙 중 소정근로시간 조항이 탈법행위에 해당하여 무효라고 본 원심의 판단은 정당하다"

**미증명** (other): 순환: 정액사납금제, 단축, 실제 근로시간 불변은 옮겼으나, 남은 요건인 회피 목적(w.evadePurpose)이 바로 다툰 점에 대한 법원의 평가다. 이를 전제로 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "소속 택시운전근로자 다수의 자발적인 동의를 받아" -/
  f1 : w.taxi = some true
  /-- [s29] 원문: "정액사납금제로 운영되는 이 사건 회사" -/
  f2 : w.fixedQuota = some true
  /-- [s29] 원문: "소정근로시간을 단축하는 내용으로 취업규칙을 순차로 변경하였다" -/
  f3 : w.shortened = some true
  /-- [s12] 원문: "실근로시간이 종전과 변함이 없는데도 2회에 걸쳐 취업규칙을 변경하여 기존 소정근로시간을 단축하였다" -/
  f4 : w.noRealChange = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    fixedQuota := some true
    shortened := some true
    noRealChange := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015도676-2 — 보정용

법원의 결론: 최저임금법 제28조 위반죄가 성립하지 않는다(고의를 인정하기 어렵다)
[s36] 원문: "피고인에게 구 최저임금법 제6조 제1항, 제28조 위반죄의 고의가 있었다고 단정할 수 없다"

**미증명** (other): 순환: 다툴 만한 근거가 있는지(w.disputable)가 다툰 점이고 NoIntent는 그 술어 자체다. 근거가 된 사정(근로자 다수의 동의, 고용노동부 지침·판결의 부재, 고정급의 증가, 단축된 시간 기준으로는 미달 자료가 없음)에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "소속 택시운전근로자 다수의 자발적인 동의를 받아" -/
  f1 : w.taxi = some true
  /-- [s29] 원문: "정액사납금제로 운영되는 이 사건 회사" -/
  f2 : w.fixedQuota = some true
  /-- [s29] 원문: "소정근로시간을 단축하는 내용으로 취업규칙을 순차로 변경하였다" -/
  f3 : w.shortened = some true
  /-- [s12] 원문: "실근로시간이 종전과 변함이 없는데도 2회에 걸쳐 취업규칙을 변경하여 기존 소정근로시간을 단축하였다" -/
  f4 : w.noRealChange = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    fixedQuota := some true
    shortened := some true
    noRealChange := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2015Do676
