import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1992-12-22 선고 92누9944 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-12-22_92누9944.md` (sha256 `b41048302c067bd1…`).
문장 대장: `docs/pit88/ledger/92누9944.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C92Nu9944

namespace I1

/-!
## 쟁점 92누9944-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s11] 원문: "논지는 이 점을 지적하는 범위 안에서 이유 있다"

이 판결이 스스로 세운 법리로 증명함: rescission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "대금 90,000,000원에 매도하기로 하는 매매계약을 체결" -/
  f1 : w.form = some .sale
  /-- [s10] 원문: "계약의 합의해제가 있었고" -/
  f2 : w.undo = .agreedRescission

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .sale
    undo := .agreedRescission }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C92Nu9944
