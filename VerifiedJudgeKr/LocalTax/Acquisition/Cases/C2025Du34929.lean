import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2026-01-08 선고 2025두34929 (취득세부과처분취소[신탁법상 신탁계약인지 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-01-08_2025두34929.md` (sha256 `e264722372db425f…`).
문장 대장: `docs/acq7/ledger/2025두34929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2025Du34929

namespace I1

/-!
## 쟁점 2025두34929-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s38] 원문: "무효라고 판단한 것은 정당하다"

**미증명** (other): 다툼은 수탁자의 관리·처분권을 박탈하고 위탁자가 회수할 수 있는 계약이 신탁인지이다. TrustorLiable의 부정은 그 두 판단을 묶은 모양이라, 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고들이 제1, 2지분을 각각 취득하였음을" -/
  f1 : w.subject = .trustorChange

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .trustorChange }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2025Du34929
