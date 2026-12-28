import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2012-11-12 선고 2012마858 (가처분이의)

원문: precedent-kr `민사/대법원/대법원_2012-11-12_2012마858.md` (sha256 `98b8b9f42bd53e94…`).
문장 대장: `docs/cba32/ledger/2012마858.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2012Ma858

namespace I1

/-!
## 쟁점 2012마858-1 — 보정용

법원의 결론: 단일화 절차 없이 기존의 단체교섭을 계속할 수 있다
[s16] 원문: "법 부칙 제4조에 따라 2011. 7. 1. 이후에도 교섭당사자로서의 지위가 계속 유지된다고 보아야 할 것이다"

**미증명** (other): 순환: 2011. 7. 1. 당시 단체교섭 중이었다는 말(s16)은 결론과 같은 문장에 있는 적용 판단이다. 사실문(s15)은 파업·직장폐쇄로 중단된 뒤 2010. 11. 3. 재개에 합의했고 사용자가 응하지 않았다는 데까지만 말한다. 그날 교섭 중이었는지를 다투지 않았다는 구절도 없어 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "채권자는 2010. 3.경부터 채무자를 상대로 단체교섭을 진행하였으나" -/
  f1 : ∃ a, w.talksFrom = some a ∧ a / 10000 = 2010

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ a, w.talksFrom = some a ∧ a ≤ 20110701 := by
  obtain ⟨a, h1, h2⟩ := hf.f1
  have h : ∀ n : Nat, n / 10000 = 2010 → n ≤ 20110701 := by omega
  exact ⟨a, h1, h a h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    talksFrom := some 20100301 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2012Ma858
