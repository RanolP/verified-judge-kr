import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2006-07-06 선고 2004두14373 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-06_2004두14373.md` (sha256 `c5804331b2416db0…`).
문장 대장: `docs/inh60/ledger/2004두14373.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2004Du14373

namespace I1

/-!
## 쟁점 2004두14373-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s25] 원문: "같은 취지인 원심의 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같은 비상장주식의 평가방법에 관한 법리오해 등의 위법이 있다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(2000. 12. 29. 법률 제6301호로 개정되기 전의 것) 제13조 제1항 제2호" -/
  f1 : w.act = some .ietga
  /-- [s8] 원문: "원고들은 망인이 보유하고 있던 소외회사의 주식(이하 ‘이 사건 주식’이라 한다)을 상속받았는데" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "2000. 9. 28. 사망하였는데" -/
  f3 : w.baseDate = 20000928
  /-- [s24] 원문: "상속재산인 소외회사의 이 사건 비상장주식" -/
  f4 : w.asset = .unlistedShare
  /-- [s24] 원문: "이 사건 비상장주식의 상속개시일 당시의 가액을 법 시행령상의 보충적 평가방법에 의하여 평가하면서" -/
  f5 : w.method = .supplementary
  /-- [s16] 원문: "이 사건 토지를 제외한 나머지 소외회사의 자산만을 기준으로" -/
  f6 : w.corpOwnsItem = some true
  /-- [s11] 원문: "생전 증여재산인 이 사건 토지를 포함한 소외회사의 순자산가액을 기준으로 이 사건 주식의 1주당 가액을 평가하는 한편" -/
  f7 : w.itemCounted = true

theorem holding (w : World) (hf : Findings w) : NetAssetItemRight w := by
  exact ⟨by simp [NewLaw, hf.f1], hf.f4, hf.f7, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20000928
    asset := .unlistedShare
    method := .supplementary
    corpOwnsItem := some true
    itemCounted := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2004Du14373
