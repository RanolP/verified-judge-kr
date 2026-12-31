import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2017-03-15 선고 2016도17442 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2017-03-15_2016도17442.md` (sha256 `98c178d44df84e5e…`).
원심: 의정부지방법원 2016-10-07 선고 2015노3482, precedent-kr `형사/하급심/의정부지방법원_2016-10-07_2015노3482.md` (sha256 `726f52a1d2d544a9…`).
문장 대장: `docs/traffic3/ledger/2016도17442.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2016Do17442

namespace I1

/-!
## 쟁점 2016도17442-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s13] 원문: "원심의 위와 같은 판단은 수긍할 수 있다"

**미증명** (other): 순환: 다툰 핵심이 바로 보행신호가 적색일 때 먼저 횡단보도에 들어간 운전자가 일시정지하지 않은 것이 보행자 보호의무 위반인지다(제1심은 아니라고, 원심·대법원은 그렇다고 했다. s12~s14, a10, a21, a32). failedToYield가 그 판단이고 directCause도 함께 판단된 것이어서 전제로 받으면 결론이 그대로 나온다. 피해자가 보호 대상인 보행자였다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피해자를 충격하여 피해자에게 상해를 입혔고" -/
  f1 : w.charge = .injury
  /-- [s12] 원문: "도로교통법 제27조 제1항에서 정한 ‘횡단보도에서의 보행자 보호의무’를 위반하여 이 사건 사고가 발생한 것" -/
  f2 : w.raised = some [.clause .crosswalk]
  /-- [s12] 원문: "횡단보도의 보행자 신호가 녹색 등화로 바뀌었음에도" -/
  f3 : w.pedLight = .green
  /-- [원심 의정부지방법원 2016-10-07 선고 2015노3482 · a31] 원문: "피해자가 녹색 등화로 바뀐 사실을 확인하고 횡단보도에서 뛰어나가기 시작할 무렵에는"
  상급심이 수긍함: [s13] "원심의 위와 같은 판단은 수긍할 수 있다" -/
  f4 : w.pedOnCrosswalk = true
  /-- [원심 의정부지방법원 2016-10-07 선고 2015노3482 · a31] 원문: "피해자가 녹색 등화로 바뀐 사실을 확인하고 횡단보도에서 뛰어나가기 시작할 무렵에는"
  상급심이 수긍함: [s13] "원심의 위와 같은 판단은 수긍할 수 있다" -/
  f5 : w.pedMode = .walking

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "횡단보도 위에서 일시정지를 하지 아니한 업무상 과실로 피해자를 충격하여" -/
  a1 : w.failedToYield
  /-- [s12] 원문: "위와 같은 피고인의 과실과 피해자가 입은 상해 사이에 상당인과관계도 인정된다" -/
  a2 : w.directCause .crosswalk

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.charge = .injury ∧ PedProtected w := by
  refine ⟨hf.f1, hf.f4, by simp [hf.f3], ?_⟩
  simp [hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .crosswalk]
    pedOnCrosswalk := true
    pedLight := .green
    failedToYield := True
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2016Do17442
