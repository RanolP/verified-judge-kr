import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1982-11-23 선고 82누400 (부과가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-11-23_82누400.md` (sha256 `b27bf591b2c100b3…`).
문장 대장: `docs/vat26/ledger/82누400.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C82Nu400

namespace I1

/-!
## 쟁점 82누400-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s10] 원문: "원심의 사실인정 및 판단은 정당하다고 수긍이 가고"

**미증명** (rule_gap): '본래의 성상이 변하지 아니하는 원시가공'인지가 곧 다툼이다. 수증기로 쪄도 성상이 변하지 않는다는 인정은 그 요건 자체의 말이라 전제로 받으면 결론과 같다. 국내산 여부도 조문 문구를 되풀이한 판단 구절뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "한지, 지폐나 고급펄프의 원료로 사용되는 사실" -/
  f1 : w.edible = some false
  /-- [s8] 원문: "원고가 생산판매한 삼아피" -/
  f2 : w.activity = .goodsSale

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.natureUnchanged → w.domestic = some true → Exempt w := by
  intro h1 h2
  have h : FoodExempt w :=
    ⟨Or.inl hf.f2, by simp [PrimaryOnly, h1], Or.inr ⟨hf.f1, h2⟩⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    edible := some false
    activity := .goodsSale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C82Nu400
