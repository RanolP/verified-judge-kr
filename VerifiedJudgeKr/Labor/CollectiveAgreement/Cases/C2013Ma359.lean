import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2013-05-09 선고 2013마359 (단체교섭응낙 가처분)

원문: precedent-kr `민사/대법원/대법원_2013-05-09_2013마359.md` (sha256 `bfb562c21622fe40…`).
문장 대장: `docs/cba32/ledger/2013마359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Ma359

namespace I1

/-!
## 쟁점 2013마359-1 — 보정용

법원의 결론: 단일화 절차 없이 기존의 단체교섭을 계속할 수 있다
[s9] 원문: "교섭당사자의 지위가 유지되는 노동조합이 2011. 7. 1.부터 1년간 단체협약을 체결하지 못하였다고 하여 교섭당사자의 지위가 박탈된다고 볼 것은 아니다"

**미증명** (no_facts): 채권자가 2011. 7. 1. 당시에도 단체교섭 중이었다고 말하는 구절이 없어 talksThrough를 채울 수 없다. s10은 원심이 채권자의 지위가 유지되었다고 보았다고만 하고, 이를 전제로 받으면 목표(TalksKept) 자체를 받는 순환이다. 또 이 판결에서 다툰 점은 시행령 제14조의10 제3항(1년 안에 협약을 체결하지 못한 경우)이 부칙 제4조의 지위에 적용되는지인데, 그 규정과 1년 경과를 담는 규칙·어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2010. 12.경부터 채무자와 사이에 단체교섭을 진행하였던 채권자" -/
  f1 : ∃ a, w.talksFrom = some a ∧ a < 20110701

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ a, w.talksFrom = some a ∧ a ≤ 20110701 := by
  obtain ⟨a, h1, h2⟩ := hf.f1
  exact ⟨a, h1, Nat.le_of_lt h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    talksFrom := some 20101201 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2013Ma359
