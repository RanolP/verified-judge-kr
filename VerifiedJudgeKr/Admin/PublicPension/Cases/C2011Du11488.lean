import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2012-10-11 선고 2011두11488 (퇴직급여제한지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2012-10-11_2011두11488.md` (sha256 `ed7711e2cae9aba5…`).
문장 대장: `docs/opens65/ledger/2011두11488.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2011Du11488

namespace I1

/-!
## 쟁점 2011두11488-1 — 보정용

법원의 결론: 급여 감액사유에 해당하지 않는다
[s11] 원문: "원심의 이러한 판단은 앞서 본 법리에 기초한 것으로서"

**미증명** (other): 순환: 출장비 유용이 해임의 주된 사유가 아니고 그것만으로 해임할 정도도 아니라는 점이 바로 다툰 평가여서, 이를 전제로 받아야만 결론이 나온다. 공금 외의 징계사유가 있으므로 그 둘 가운데 하나가 있어야 감액사유가 된다는 것만 부분증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "‘공금의 횡령·유용으로 징계 해임된 경우’에 해당한다는 이유로" -/
  f1 : w.reason = some .removal
  /-- [s10] 원문: "원고는 경상북도 교육감으로부터 해임처분을 받았고" -/
  f2 : ∃ d, w.removedOn = some d
  /-- [s10] 원문: "일과시간 중에도 소외인을 만나 성관계를 가지는 등 수개월 동안 성관계를 맺은 사실 외에" -/
  f3 : ∃ ms, w.misconducts = some ms ∧ .other ∈ ms
  /-- [s10] 원문: "소외인과 동행하여 다녀오면서 이를 출장으로 처리하여 출장비 176,000원을 수령하고" -/
  f4 : ∃ ms, w.misconducts = some ms ∧ .publicFunds ∈ ms

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .removal
    removedOn := some 20090101
    misconducts := some [.other, .publicFunds] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2011Du11488
