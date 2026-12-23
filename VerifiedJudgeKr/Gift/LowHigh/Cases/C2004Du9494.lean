import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2005-10-28 선고 2004두9494 (증여세및양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-10-28_2004두9494.md` (sha256 `c4360438436a6729…`).
문장 대장: `docs/gift35/ledger/2004두9494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2004Du9494

namespace I3

/-!
## 쟁점 2004두9494-3 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s20] 원문: "원심의 위와 같은 인정과 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: non_cash_consideration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세 및 증여세법으로 전문 개정되기 전의 것) 제34조의2 제1항" -/
  f1 : w.article = .ita34_2
  /-- [s19] 원문: "이에 대한 대가로 소외 1은 이 사건 부산토지와 그 지상건물 등을 원고들에게 양도하기로 약정한 것인 점" -/
  f2 : w.direction = .lowPurchase
  /-- [s19] 원문: "원고들이 소외 1을 상대로 제기한 형사고소와 민사소송 등을 전부 취소 또는 취하하며, 이에 대한 대가로 소외 1은 이 사건 부산토지와 그 지상건물 등을 원고들에게 양도하기로 약정한 것인 점" -/
  f3 : w.nonCashConsideration = true
  /-- [s11] 원문: "원고들은 1992. 9. 30. 소외 1과의 교환계약에 의하여 부산토지 및 그 지상건물을 취득한 다음" -/
  f4 : w.dealDate = some 19920930

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이 사건 교환계약에 의한 쌍방의 급부는 대등하다고까지는 할 수 없다고 하더라도 현저히 균형을 잃은 것이라고 할 수 없고" -/
  a1 : ¬ w.grosslyLow

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f3, ha.a1⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    nonCashConsideration := true
    dealDate := some 19920930 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.LowHigh.Cases.C2004Du9494
