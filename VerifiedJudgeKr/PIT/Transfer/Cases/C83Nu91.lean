import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1983-04-26 선고 83누91 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-26_83누91.md` (sha256 `dfe12f09a97816e9…`).
문장 대장: `docs/pit88/ledger/83누91.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu91

namespace I1

/-!
## 쟁점 83누91-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "원심의 위 인정판단은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "대금 2,300만원에 매매계약을 체결" -/
  f1 : w.form = some .sale
  /-- [s9] 원문: "위 매매계약을 합의 해제한 사실" -/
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

end VJK.PIT.Transfer.Cases.C83Nu91
