import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2014-05-16 선고 2012다114851 (공사도급계약해지무효확인)

원문: precedent-kr `민사/대법원/대법원_2014-05-16_2012다114851.md` (sha256 `52f0ddc74f8278bf…`).
문장 대장: `docs/rehab152/ledger/2012다114851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2012Da114851

namespace I1

/-!
## 쟁점 2012다114851-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s11] 원문: "이 사건 가지급물반환채권은 회생채권에 해당하고"

**미증명** (rule_gap): 가지급물의 지급이 개시 전이라는 부분만 증명된다(부분 증명). 규칙은 가집행 실효를 조건으로 하는 가지급물반환채권의 주요한 원인이 가지급물의 지급이라는 법리([s8])를 담지 않고 .other는 mainCause 판단을 요구한다. 회생채권인지가 바로 이 쟁점이어서 mainCause를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2012. 5. 10. 소외 회사에 대한 회생절차개시결정이 내려진 사실" -/
  f1 : w.act = .drba ∧ w.commence = some 20120510
  /-- [s10] 원문: "이 사건 가집행선고부 제1심판결에 따라" -/
  f2 : w.cause = some .other
  /-- [s10] 원문: "2011. 6. 29. 및 2011. 7. 1. 소외 회사에 가지급금 합계 5,265,277,506원을 지급한 사실" -/
  f3 : w.causeOn = some 20110701

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CauseBefore w := by
  simp only [CauseBefore, hf.f3, hf.f1.2]
  exact Or.inl (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commence := some 20120510
    cause := some .other
    causeOn := some 20110701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2012Da114851
