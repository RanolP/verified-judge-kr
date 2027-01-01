import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2005-05-26 선고 2003두6153 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-26_2003두6153.md` (sha256 `247b1b00045ed136…`).
문장 대장: `docs/inh60/ledger/2003두6153.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du6153

namespace I1

/-!
## 쟁점 2003두6153-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "위와 같은 원심의 판단은 옳은 것으로 수긍이 가고, 거기에 비상장주식의 평가 또는 '소송 중의 권리'의 가액의 평가에 관한 법리를 오해한 위법 등이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: suit_claim_confirmed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s10] 원문: "이 사건 상속세부과처분" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "이 사건 상속개시 당시에 □□□□ 주식회사(이하 '소외 회사'라 한다)가 광주군수를 상대로 취득세부과처분취소소송을 제기하여 소송 계속중에 있다가" -/
  f3 : w.claimInSuit = true
  /-- [s10] 원문: "그 후 이 사건 상속세부과처분 이전에 취득세부과처분에 대한 취소판결이 확정되어 기왕에 납부한 취득세를 모두 환급받았다면" -/
  f4 : w.suitConfirmed = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → SuitClaimCounts w := by
  exact fun hs => ⟨by simp [OldLaw, hf.f1], hf.f3, hf.f4, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    claimInSuit := true
    suitConfirmed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2003Du6153
