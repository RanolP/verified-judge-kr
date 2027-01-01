import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2004-07-22 선고 2002두9322 (상속세부과처분취소·상속세고지처분부분취소)

원문: precedent-kr `세무/대법원/대법원_2004-07-22_2002두9322_9339.md` (sha256 `30b9d7a2d22195d9…`).
문장 대장: `docs/inh60/ledger/2002두9322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2002Du9322

namespace I2

/-!
## 쟁점 2002두9322-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s12] 원문: "원심의 사실인정과 판단은 정당하고 거기에 상고이유에서 주장하는 바와 같은 비상장주식의 평가방법에 관한 법리오해 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: goodwill_in_net_asset, subsidiary_over_ten_percent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s11] 원문: "상속재산인 이 사건 비상장주식" -/
  f2 : w.cause = .inheritance
  /-- [s11] 원문: "상속재산인 이 사건 비상장주식" -/
  f3 : w.asset = .unlistedShare
  /-- [s11] 원문: "펜타컴퓨터가 전액 출자한 펜타시스템" -/
  f4 : w.subsidiaryPermille = some 1000

theorem holding (w : World) (hf : Findings w) : SubsidiaryGoodwillCounts w := by
  exact ⟨by simp [OldLaw, hf.f1], hf.f3, _, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .unlistedShare
    subsidiaryPermille := some 1000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2002Du9322
