import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1978-08-22 선고 77누223 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1978-08-22_77누223.md` (sha256 `8d87c6073915a507…`).
문장 대장: `docs/gift35/ledger/77누223.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C77Nu223

namespace I1

/-!
## 쟁점 77누223-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s12] 원문: "원심의 위 판단은 당원 1973.3.13. 선고 73누6 판결에 따른 것으로서 동 판단을 위법하다고 할 수 없으며"

**미증명** (circular): 다툰 점은 평가액 1,691원인 주식을 1,200원(70.96%)에 산 것이 현저히 저렴한 가액의 양수인지 하나인데, 그 답을 원심 판단의 결론 문장 그대로 전제로 받고 있었다. 1977. 1. 1. 전에는 수치 기준이 없고, 대법원이 따랐다고 한 73누6 판결의 원문은 저장소에 없어 기준을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조의2" -/
  f1 : w.article = .ita34_2
  /-- [s8] 원문: "원고가 1973.3.15 그의 형인 소외 한정태로부터 동인 소유의 당시 비상장법인이던 소외 대한잉크페인트제조주식회사의 액면가액 금 500원, 주식 15,000주를 주당 금 1,200원씩 도합 금 18,000,000원에 매수하였는데" -/
  f2 : w.dealDate = some 19730315 ∧ w.direction = .lowPurchase
  /-- [s8] 원문: "주식 15,000주를 주당 금 1,200원씩 도합 금 18,000,000원에 매수하였는데" -/
  f3 : w.price = 1200 ∧ w.qty = 15000
  /-- [s8] 원문: "원고가 1973.3.15 그의 형인 소외 한정태로부터" -/
  f4 : Tie.relative ∈ w.ties

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "현저히 저렴한 가액의 대가로서 재산을 양도받은 경우에 해당하지 않는다고 봄이 상당하다고" -/
  a1 : ¬ w.grosslyLow

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.grosslyLow → ¬ Taxable w := by
  intro hl
  refine not_taxable_old_of_not_gap w hf.f1 ?_
  simp only [OldGap, hf.f2.2]
  rintro (⟨_, h⟩ | ⟨h, _⟩)
  · exact hl h
  · simp [From1977, dateFrom, hf.f2.1] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    dealDate := some 19730315
    price := 1200
    qty := 15000
    ties := [.relative] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C77Nu223
