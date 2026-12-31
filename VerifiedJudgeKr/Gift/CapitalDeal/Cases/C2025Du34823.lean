import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2026-01-15 선고 2025두34823 (증여세부과처분취소[증여추정 또는 증여의제재산(이익)의 취득시기가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-01-15_2025두34823.md` (sha256 `41659aaae1defd98…`).
문장 대장: `docs/gift38/ledger/2025두34823.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2025Du34823

namespace I1

/-!
## 쟁점 2025두34823-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s40] 원문: "이러한 원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: settlement_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "제45조의5에 따라" -/
  f1 : w.basis = some .specificCorpDeemed
  /-- [s12] 원문: "2019. 5. 17. 소외 1 회사로부터 잔금을 지급받았으며" -/
  f2 : w.giftDate = some 20190517
  /-- [s12] 원문: "2019. 4. 10. 소외 1 회사에 이를 200억 원에 매도하고" -/
  f3 : w.saleToCorp = true
  /-- [s12] 원문: "2019. 5. 17. 소외 1 회사로부터 잔금을 지급받았으며" -/
  f4 : w.settledOn = some 20190517

theorem holding (w : World) (hf : Findings w) : DeemedSaleDate w 20190517 := by
  exact ⟨hf.f1, hf.f3, hf.f4, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorpDeemed
    giftDate := some 20190517
    saleToCorp := true
    settledOn := some 20190517 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2025Du34823
