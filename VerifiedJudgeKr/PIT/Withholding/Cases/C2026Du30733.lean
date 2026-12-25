import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2026-09-10 선고 2026두30733 (배당소득세부과처분취소등청구의소)

원문: precedent-kr `세무/대법원/대법원_2026-09-10_2026두30733.md` (sha256 `d0ab001ac79de0b8…`).
문장 대장: `docs/pit127/ledger/2026두30733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2026Du30733

namespace I1

/-!
## 쟁점 2026두30733-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s24] 원문: "‘잉여금’에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: accounting_surplus
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위와 같이 계상된 자본잉여금 중 24,039,071,206원(이하 ‘이 사건 잉여금’이라 한다) 등을 자본에 전입하였고" -/
  f1 : w.accountingSurplusCapitalized = true
  /-- [s13] 원문: "원고의 주주들은 무상주를 취득하였다" -/
  f2 : w.bonusSharesIssued = true

theorem holding (w : World) (hf : Findings w) : DeemedDividendMain w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accountingSurplusCapitalized := true
    bonusSharesIssued := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C2026Du30733
