import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1987-09-22 선고 87누476 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-09-22_87누476.md` (sha256 `e258309b240d71e9…`).
문장 대장: `docs/nts14/ledger/87누476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C87Nu476

namespace I1

/-!
## 쟁점 87누476-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s14] 원문: "원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: owner_auction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고소유의 판시 부동산" -/
  f1 : .holder ∈ w.owned
  /-- [s12] 원문: "경락되어 동 소외인들 명의로 소유권이전등기가 경료" -/
  f2 : w.auctioned
  /-- [s14] 원문: "원고에 대하여 판시 세금을 부과고지" -/
  f3 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : OwnerAuctionIsTransfer w := by
  exact ⟨hf.f2, .owned hf.f1, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    owned := [.holder],
    auctioned := True,
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C87Nu476
