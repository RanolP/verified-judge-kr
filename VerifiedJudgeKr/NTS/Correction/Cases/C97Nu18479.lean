import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1998-02-27 선고 97누18479 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-27_97누18479.md` (sha256 `bc51ec67a8676526…`).
문장 대장: `docs/nts22/ledger/97누18479.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C97Nu18479

namespace I1

/-!
## 쟁점 97누18479-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s10] 원문: "그 통지방법이 위법하다고 할 수 없고"

이 판결이 스스로 세운 법리로 증명함: full_notice_then_reduction, original_survives_reduction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1995. 12. 16. 자로 원고에게 고지함에 있어서 과세표준과 세율·세액 및 그 산출근거, 납부기한 등을 기재한 납세고지서를 송달" -/
  f1 : w.originalNoticeComplete = some true
  /-- [s10] 원문: "1996. 1. 25. 자로 당초에 고지된 세액 및 납부기한과 함께 경정된 세액을 표시한 세액경정 통보서를 송달" -/
  f2 : w.decreaseOn = some 19960125
  /-- [s10] 원문: "원고가 자산양도차익 예정신고시 자진납부한 양도소득세 금 2,322,280원을 공제하지 아니한 것을 뒤늦게 발견하고 그 세액을 금 56,358,700원으로 감액경정결정" -/
  f3 : w.decreaseByCreditOnly = some true

theorem holding (w : World) (hf : Findings w) : RemainingOriginalStands w := by
  exact ⟨hf.f1, hf.f3, 19960125, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    originalNoticeComplete := some true
    decreaseOn := some 19960125
    decreaseByCreditOnly := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C97Nu18479
