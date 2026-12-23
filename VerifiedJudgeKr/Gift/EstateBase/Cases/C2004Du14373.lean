import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2006-07-06 선고 2004두14373 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-06_2004두14373.md` (sha256 `c5804331b2416db0…`).
문장 대장: `docs/inh13/ledger/2004두14373.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2004Du14373

namespace I1

/-!
## 쟁점 2004두14373-1 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s24] 원문: "망인이 상속개시일 전에 비상장법인인 소외회사에게 증여한 이 사건 토지의 증여일 당시의 시가로 평가한 가액을 상속세 과세가액에 산입하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(2000. 12. 29. 법률 제6301호로 개정되기 전의 것) 제13조 제1항 제2호" -/
  f1 : w.lawBefore = some 6301
  /-- [s8] 원문: "2000. 9. 28. 사망하였는데" -/
  f2 : w.death = some 20000928
  /-- [s8] 원문: "사망 전인 1999. 12. 29. 망인이 소유하고 있던 이 사건 토지를 소외회사에게 증여한 사실" -/
  f3 : w.giftMade = true
  /-- [s8] 원문: "사망 전인 1999. 12. 29. 망인이 소유하고 있던 이 사건 토지를 소외회사에게 증여한 사실" -/
  f4 : w.giftTiming = .on 19991229
  /-- [s8] 원문: "비상장법인인 소외 대광다이캐스트공업 주식회사(이하 ‘소외회사’라고 한다)를 경영하던 자로서 2000. 9. 28. 사망하였는데, 사망 전인 1999. 12. 29. 망인이 소유하고 있던 이 사건 토지를 소외회사에게 증여한 사실" -/
  f5 : w.donee = some .nonHeir

theorem holding (w : World) (hf : Findings w) : GiftAdded w := by
  refine ⟨hf.f3, .nonHeir, hf.f5, Or.inr (Or.inr ⟨?_, ?_⟩)⟩
  · simp [Gift105, verIn, hf.f1]
  · simp [InYears, Within, Donee.isHeir, oldYears, newYears, hf.f4, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6301
    death := some 20000928
    giftMade := true
    giftTiming := .on 19991229
    donee := some .nonHeir }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2004Du14373
