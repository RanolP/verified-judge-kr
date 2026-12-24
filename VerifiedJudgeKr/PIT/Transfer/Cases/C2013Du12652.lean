import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2015-08-27 선고 2013두12652 (양도소득세등부과처분)

원문: precedent-kr `세무/대법원/대법원_2015-08-27_2013두12652.md` (sha256 `5413ddf13a0722e9…`).
문장 대장: `docs/pit88/ledger/2013두12652.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2013Du12652

namespace I1

/-!
## 쟁점 2013두12652-1 — 검증용(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s13] 원문: "주식의 양도가 위와 같은 환매로 인하여 없어진 것처럼 취급할 수 없다"

이 판결이 스스로 세운 법리로 증명함: repurchase_new
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2007. 3. 20." -/
  f1 : w.date = some 20070320
  /-- [s8] 원문: "대표이사 겸 대주주인 원고" -/
  f2 : w.asset = some .taxableShare
  /-- [s8] 원문: "주식양수도 계약을 체결" -/
  f3 : w.form = some .sale
  /-- [s8] 원문: "원고는 이 사건 주식에 대한 이익소각 또는 유상감자에 갈음하여 이 사건 주식을 다시 매수하기로 한 사실" -/
  f4 : w.undo = .repurchase

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ ¬ Undone w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 20070320
    asset := some .taxableShare
    form := some .sale
    undo := .repurchase }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2013Du12652
