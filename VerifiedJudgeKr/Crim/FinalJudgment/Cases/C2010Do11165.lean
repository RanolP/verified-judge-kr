import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2010-10-28 선고 2010도11165 (사기)

원문: precedent-kr `형사/대법원/대법원_2010-10-28_2010도11165.md` (sha256 `a0fc2b15000e2e02…`).
문장 대장: `docs/jeop326/ledger/2010도11165.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2010Do11165

namespace I1

/-!
## 쟁점 2010도11165-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s15] 원문: "그 확정판결의 기판력이 이 사건 공소사실에까지 미치는 것은 아니므로, 이 사건 공소사실에 대하여 면소를 선고할 수 없다"

**미증명** (other): 순환: 확정 범죄사실과 공소사실의 동일성, 1죄·상상적 경합 여부가 상고이유로 다툰 바로 그 점이다(s12, s14, s16). "동일성이 있다고 할 수 없다"는 판단을 전제로 받으면 결론을 되풀이하게 된다. 기준시 뒤의 범행이라는 등 다른 길도 없다. 증명한 것은 확정판결이 있다는 점뿐이고 "미치지 않는다"는 결론의 일부는 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "징역 1년에 집행유예 2년을 선고받아" -/
  f1 : w.prior = some .judgment
  /-- [s9] 원문: "같은 달 29일 그 판결이 확정되었는데" -/
  f2 : w.priorFinal = some true
  /-- [s9] 원문: "같은 달 29일 그 판결이 확정되었는데" -/
  f3 : w.ref = some (.finality 20060629)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    ref := some (.finality 20060629)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2010Do11165
