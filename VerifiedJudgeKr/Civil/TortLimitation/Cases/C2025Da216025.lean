import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2025-12-11 선고 2025다216025 (손해배상(기)[주식회사가 본부장 등의 명칭을 사용하여 업무를 집행한 사람들을 상대로 상법 제401조의2 제1항에 따른 손해배상을 청구한 사건])

원문: precedent-kr `민사/대법원/대법원_2025-12-11_2025다216025.md` (sha256 `fdeadce23f05cc28…`).
문장 대장: `docs/tort766/ledger/2025다216025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2025Da216025

namespace I2

/-!
## 쟁점 2025다216025-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s14] 원문: "소멸시효 완성 등에 관한 법리를 오해하고 판단을 누락하거나 채증법칙을 위반한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: art401_2_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "상법 제401조의2 제1항에 따라 이사로 의제되는 자" -/
  f1 : w.basis = .deemedDirector

theorem holding (w : World) (hf : Findings w) : ¬ ShortLapsed w := by
  exact not_short_of_basis w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .deemedDirector }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2025Da216025
