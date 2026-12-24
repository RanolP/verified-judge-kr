import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2001-05-29 선고 2000두8127 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-05-29_2000두8127.md` (sha256 `42dacf8954880a6c…`).
문장 대장: `docs/cit25/ledger/2000두8127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2000Du8127

namespace I1

/-!
## 쟁점 2000두8127-1 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s9] 원문: "원심의 위와 같은 사실인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: low_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 주식을 1주당 1,000원에 양도한 사실" -/
  f1 : w.salePrice = some 10000
  /-- [s8] 원문: "정상가액이 2,473.8원인 점" -/
  f2 : w.normalLow = some 24738

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 주식을 처분함에 있어 정상가액보다 낮은 가격으로 매도할 만한 정당한 사유가 있었다고 보기 어렵고" -/
  a1 : w.unjustified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : IsDonation w := by
  exact .lowSale 10000 24738 hf.f1 hf.f2 (by decide) ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    salePrice := some 10000
    normalLow := some 24738
    unjustified := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C2000Du8127
