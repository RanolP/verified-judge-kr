import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1988-06-28 선고 88누3734 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-06-28_88누3734.md` (sha256 `2dbc74634da6b03b…`).
문장 대장: `docs/pit88/ledger/88누3734.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C88Nu3734

namespace I1

/-!
## 쟁점 88누3734-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s12] 원문: "법리오해의 위법이 있다할 수 없다"

이 판결이 스스로 세운 법리로 증명함: security
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "채무담보의 목적으로 경료된 것임" -/
  f1 : w.form = some .securityTitle

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityTitle }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C88Nu3734
