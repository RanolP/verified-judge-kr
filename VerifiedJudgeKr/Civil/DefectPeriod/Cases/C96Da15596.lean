import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1997-06-13 선고 96다15596 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1997-06-13_96다15596.md` (sha256 `8fdee7fda446be34…`).
문장 대장: `docs/sale573/ledger/96다15596.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C96Da15596

namespace I1

/-!
## 쟁점 96다15596-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s10] 원문: "1994. 1. 20.에 제기한 이 사건 소는 제척기간을 도과하지 않았다고 할 것이므로"

**미증명** (other): 순환. 다툰 점이 1년의 기산점이고, 이전할 수 없음이 확실하게 된 사실을 안 날이 1993. 3. 11.이라는 전제는 그에 대한 법원의 결론이다. 그 날을 받으면 기간 안의 행사가 나온다는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 소외 1, 소외 2에게 그 중 각 125/900 지분에 관하여 명의신탁 해지를 원인으로 한 소유권이전등기를 경료함으로써 사실상 위 지분을 다시 취득하여 매수인인 원고에게 이전할 수 없게 되었다" -/
  f1 : w.basis = some .partialRight
  /-- [s10] 원문: "원고가 이 사건 매매계약 당시에 목적물인 임야의 2/3 지분 중 일부가 피고에게 속하지 않음을 알고 있었다고 볼 만한 자료가 없는" -/
  f2 : w.goodFaith = some true
  /-- [s10] 원문: "1994. 1. 20.에 제기한 이 사건 소" -/
  f3 : w.sued = onDay 19940120

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.certain = onDay 19930311 → Timely w := by
  intro h
  refine ⟨by simp [NoRuin, hf.f1], 19930311, 19940120, 12, ?_, by decide, Or.inr ?_, ?_, by decide⟩
  · simp [StartFrom, hf.f1, hf.f2, h, onDay]
  · simp [hf.f3, onDay]
  · simp [AtLeast, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .partialRight
    goodFaith := some true
    sued := onDay 19940120
    certain := onDay 19930311 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C96Da15596
