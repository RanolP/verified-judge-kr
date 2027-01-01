import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2025-04-24 선고 2022두42228 (증여세부과처분취소[구 「상속세 및 증여세법」(2016. 12. 20. 법률 제14388호로 개정되기 전의 것, 이하 ‘구 상증세법’) 제39조 제1항 제1호 (다)목 및 같은 법 제4조 제4항 전단의 적용이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-04-24_2022두42228.md` (sha256 `a6d36d1597df353f…`).
문장 대장: `docs/gift38/ledger/2022두42228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2022Du42228

namespace I1

/-!
## 쟁점 2022두42228-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s30] 원문: "이 사건 처분이 적법하다는 원심의 결론은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "제39조 제1항 제1호 (다)목(이하 ‘이 사건 과세조항’이라 한다)에 따라" -/
  f1 : w.basis = some .capIncrease
  /-- [s12] 원문: "2016. 7. 29. 제3자 배정방식의 유상증자" -/
  f2 : w.thirdPartyAllot = true
  /-- [s12] 원문: "2016. 7. 29. 제3자 배정방식의 유상증자(발행가액 1주당 500원, 발행주식 수 40만 주, 이하 ‘이 사건 유상증자’라 한다)를 실시하였고, 원고와 소외 3은 이 사건 유상증자에 참여하여 주식대금을 납입하고" -/
  f3 : w.giftDate = some 20160729
  /-- [s29] 원문: "이 사건 회사의 기존 주주가 아닌 소외 4, 소외 5에게 인수가액의 1/10에 해당하는 가액으로 양도한 사실" -/
  f4 : w.passedToDonor = some false
  /-- [s29] 원문: "2016. 12. 31. 이 사건 주식을 이 사건 회사의 기존 주주가 아닌 소외 4, 소외 5에게 인수가액의 1/10에 해당하는 가액으로 양도한 사실" -/
  f5 : w.passedOn = some 20161231

theorem holding (w : World) (hf : Findings w) : ¬ ReturnExempt w := by
  rintro ⟨_, d, r, h1, h2, h3⟩
  rw [hf.f3] at h1
  rw [hf.f5] at h2
  cases h1
  cases h2
  revert h3
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    thirdPartyAllot := true
    giftDate := some 20160729
    passedToDonor := some false
    passedOn := some 20161231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2022Du42228
