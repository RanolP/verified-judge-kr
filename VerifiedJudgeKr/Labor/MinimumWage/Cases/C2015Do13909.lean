import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2017-07-11 선고 2015도13909 (최저임금법위반·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2017-07-11_2015도13909.md` (sha256 `99c9a6f0c7427926…`).
문장 대장: `docs/minwage6/ledger/2015도13909.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2015Do13909

namespace I1

/-!
## 쟁점 2015도13909-1 — 검증용(사후 검증)

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s26] 원문: "휴게시간을 근무시간에 산입해야 한다고 보기 어려우며"

**미증명** (vocab_gap): HourKind에 휴게시간(사용자의 지휘·감독을 받지 않은 시간)이 없어 근로계약서의 24시간 중 근로 15시간, 휴게 9시간(s18)을 옮길 수 없다. 같은 문장의 포괄임금약정이 아니라는 판단도 옮길 필드가 없고, 기본급·수당의 금액이 판결문에 없어 시간급을 계산할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "주차장 관리원인 공소외 1에게" -/
  f1 : w.taxi = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015도13909-2 — 검증용(사후 검증)

법원의 결론: 최저임금법 제28조 위반죄가 성립하지 않는다(고의를 인정하기 어렵다)
[s26] 원문: "피고인에게 최저임금의 미지급과 금품 미지급에 대한 고의를 인정하기 어렵다"

**미증명** (other): 순환: 고의(w.knew)가 다툰 점이어서 그 부정을 전제로 받으면 결론을 되풀이한다. 또 원심이 든 이유는 차액 의무를 다툴 만한 근거(NoIntent)가 아니라 사용자가 다른 회사라고 인식했다는 것이어서(s21) 규칙에 없는 근거다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "주차장 관리원인 공소외 1에게" -/
  f1 : w.taxi = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2015Do13909
