import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1995-01-12 선고 94누1234 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-01-12_94누1234.md` (sha256 `31475456874c7534…`).
문장 대장: `docs/nts14/ledger/94누1234.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C94Nu1234

namespace I1

/-!
## 쟁점 94누1234-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s11] 원문: "실질과세의 원칙에 위반되어 위법"

이 판결이 스스로 세운 법리로 증명함: rescission_reverts, reverted_auction_income, seizure_relative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산에 대하여 원고 앞으로 소유권이전등기를 경료한" -/
  f1 : .holder ∈ w.titled
  /-- [s8] 원문: "같은 해 11.4. 이 사건 부동산은 소외 3에게 경락되었고, 그 시경 완납된 경락대금" -/
  f2 : w.auctioned
  /-- [s8] 원문: "같은 해 9. 15. 원고와 사이에 위 영업양도계약을 합의해제" -/
  f3 : w.rescissionDate = some 19880915
  /-- [s8] 원문: "같은 해 11.4. 이 사건 부동산은 소외 3에게 경락되었고, 그 시경 완납된 경락대금" -/
  f4 : w.auctionPaidDate = some 19881104
  /-- [s11] 원문: "원고에 대하여 양도소득세 등을 부과한 피고의 이 사건 부과처분" -/
  f5 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : RevertedBeforePaymentNotTransferor w := by
  exact ⟨hf.f2, hf.f1, .reverted hf.f1 ⟨19880915, 19881104, hf.f3, hf.f4, by decide⟩, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    auctioned := True,
    rescissionDate := some 19880915,
    auctionPaidDate := some 19881104,
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C94Nu1234
