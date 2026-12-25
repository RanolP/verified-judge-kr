import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2001-04-10 선고 99두7791 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-04-10_99두7791.md` (sha256 `25e1c80c42690c26…`).
문장 대장: `docs/pit88/ledger/99두7791.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C99Du7791

namespace I1

/-!
## 쟁점 99두7791-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "원심의 판단은 정당"

**미증명** (rule_gap): 다툼은 이 사건 부동산이 체비지·보류지 충당(환지 제외 사유)에 해당하는지인데 규칙에 그 사유를 가르는 요건이 없다. 원심의 "적용대상이 된다고 볼 수 없다"는 결론의 일부라 전제로 받지 않았다. 청산금 수령이 요건을 충족한다는 부분만 증명.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산" -/
  f1 : w.asset = some .realEstate
  /-- [s8] 원문: "청산금 339,656,880원을 지급 받은 사실" -/
  f2 : w.form = some .redevelopmentCash

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Onerous w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .redevelopmentCash }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C99Du7791
