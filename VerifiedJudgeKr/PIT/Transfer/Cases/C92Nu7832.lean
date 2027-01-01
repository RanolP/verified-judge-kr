import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1992-07-24 선고 92누7832 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-24_92누7832.md` (sha256 `149a7d0f5b2139f6…`).
문장 대장: `docs/pit88/ledger/92누7832.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C92Nu7832

namespace I1

/-!
## 쟁점 92누7832-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s9] 원문: "원심의 판단도 정당"

이 판결이 스스로 세운 법리로 증명함: security_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "돈 3,200,000원을 담보할 목적에서 매수자 명의를 원고로 함으로써 원고 앞으로 이 사건 부동산의 소유권이전등기가 경료된 사실, 위 소외 1은 원고에게 위 차용금을 일부씩 변제하여 오다가 1989. 여름 경 마지막으로 돈 500,000원을 변제함으로써 위 차용금을 완제하고, 이 사건 부동산의 소유권을 회복하여 가는 방편으로" -/
  f1 : w.form = some .securityReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C92Nu7832
