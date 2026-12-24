import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1986-09-09 선고 85누657 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누657.md` (sha256 `3275d47fcacda497…`).
문장 대장: `docs/pit88/ledger/85누657.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C85Nu657

namespace I1

/-!
## 쟁점 85누657-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s12] 원문: "법리를 오해한 위법을 저질러"

이 판결이 스스로 세운 법리로 증명함: repurchase_new
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 부동산" -/
  f1 : w.asset = some .realEstate
  /-- [s7] 원문: "경락대금 30,000,000원에 경락" -/
  f2 : w.form = some .auction
  /-- [s7] 원문: "이 사건 부동산이라 한다)을 소유하던중" -/
  f3 : w.taxpayerOwned = true
  /-- [s7] 원문: "법정화해를 하였고" -/
  f4 : w.undo = .laterAgreement

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ ¬ Undone w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .auction
    taxpayerOwned := true
    undo := .laterAgreement }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C85Nu657
