import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1984-06-26 선고 84누153 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-26_84누153.md` (sha256 `992076fa9d732b84…`).
문장 대장: `docs/pit88/ledger/84누153.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C84Nu153

namespace I1

/-!
## 쟁점 84누153-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s15] 원문: "원심이 위와 같은 취지에서 위의 부동산지분양도는"

이 판결이 스스로 세운 법리로 증명함: alimony
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 부동산지분" -/
  f1 : w.asset = some .realEstate
  /-- [s13] 원문: "위자료 및 자녀양육비조로 원고소유의 이 사건 부동산지분을 양도하기로 합의" -/
  f2 : w.form = some .alimony

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .alimony }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C84Nu153
