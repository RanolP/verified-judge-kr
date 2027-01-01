import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1986-02-25 선고 85누919 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-02-25_85누919.md` (sha256 `c6ee90c2e9767370…`).
문장 대장: `docs/pit88/ledger/85누919.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C85Nu919

namespace I1

/-!
## 쟁점 85누919-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s11] 원문: "이는 양도소득세의 과세대상이 되지 않음이 명백하다"

이 판결이 스스로 세운 법리로 증명함: security_liquidation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "담보권 실행을 위한 환가처분으로 소외 4에게 대금 16,000,000원에 매각하여 원고는 채권액에 안분비례하여 그 대금 중 일부인 금 2,285,715원을 지급받아 채권액의 일부변제에 충당하였다" -/
  f1 : w.form = some .securityLiquidation

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityLiquidation }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C85Nu919
