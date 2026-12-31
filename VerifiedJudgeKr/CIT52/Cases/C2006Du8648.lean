import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-05-17 선고 2006두8648 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-05-17_2006두8648.md` (sha256 `87bc987064f345c3…`).
원심: 광주고등법원 2006-04-27 선고 2005누1502, precedent-kr `세무/하급심/광주고등법원_2006-04-27_2005누1502.md` (sha256 `112495eaebf7c096…`).
문장 대장: `docs/cit52/ledger/2006두8648.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du8648

namespace I2

/-!
## 쟁점 2006두8648-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s13] 원문: "이 사건 처분은 위법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 원심 판결문에서 양도일(1999. 6. 5.), 양도가액(1주당 1,310원), 수량, 비상장주식이라는 사실은 얻었다. 그러나 원심도 구 상증법 제63조 제1항 제1호 다목의 보충적 평가방법으로 평가한 가액을 인정하지 않았다(무효인 시행령 규정으로 평가한 가액에 기초한 처분은 "더 나아가 살펴 볼 필요 없이 위법하다", a101). 1주당 1,309원이라는 평가액은 원고 주장(a46)일 뿐이다. 그래서 양도가액이 시가보다 낮지 않다는 것(¬ Below w)을 사실에서 끌어낼 수 없다. 부분 증명으로, 이 사건 주식의 시가는 규칙상 보충적 평가액으로만 정해진다는 것을 보였다. 특수관계는 원심이 "원고와 법인세법상 특수관계에 있는 중도곽화"(a14)라고만 적어 출자비율·지위 같은 원자 사실이 없고, 대법원이 그 평가를 수긍한 구절도 없어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항 제3호" -/
  f2 : w.decreeBefore = some 17457
  /-- [s13] 원문: "주식의 양도일 후에 증권업협회에 유가증권신고가 된 이 사건 주식" -/
  f3 : w.form = .transfer
  /-- [원심 광주고등법원 2006-04-27 선고 2005누1502 · a96] 원문: "양도일인 1999. 6. 5."
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위에서 다툼 없는 사실 등으로 인정했고(a14, a24) 판단 부분에서도 양도일을 1999. 6. 5.로 적었다(a96). 상고이유는 구 상증법 시행령 규정의 무효 여부와 유상증자 발행가액을 시가로 볼 것인지만 다투었고, 대법원도 유가증권신고가 양도일 후라는 전제에서 원심을 수긍하고 상고를 기각했다(s13, s5). -/
  f4 : w.actDate = 19990605
  /-- [원심 광주고등법원 2006-04-27 선고 2005누1502 · a14] 원문: "1주당 1,310원씩"
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위에서 다툼 없는 사실 등으로 인정한 부분이다(a24). 상고이유는 구 상증법 시행령 규정의 무효 여부와 유상증자 발행가액을 시가로 볼 것인지만 다투었고, 대법원은 상고를 기각했다(s5). -/
  f5 : w.price = 1310
  /-- [원심 광주고등법원 2006-04-27 선고 2005누1502 · a14] 원문: "주식 1,261,000주"
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위에서 다툼 없는 사실 등으로 인정한 부분이다(a24). 상고이유는 구 상증법 시행령 규정의 무효 여부와 유상증자 발행가액을 시가로 볼 것인지만 다투었고, 대법원은 상고를 기각했다(s5). -/
  f6 : w.qty = 1261000
  /-- [원심 광주고등법원 2006-04-27 선고 2005누1502 · a96] 원문: "양도일인 1999. 6. 5. 현재 한국증권거래소에서 거래되거나 한국증권업협회에 등록된 법인의 주식도 아니므로"
  상급심이 수긍함: [s16] "시가가 불분명한 이 사건 주식에 대하여는 구 상속세 및 증여세법 제63조 제1항 제1호 (다)목이 정하고 있는 보충적 평가방법으로 그 가액을 평가하는 것이 옳다고 판단한 것은 정당하고" -/
  f7 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "시가가 불분명한 이 사건 주식" -/
  a1 : ∀ c, ¬ ComparableOk w c

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ m, Market w m → w.supplementary = some m ∧ w.supplementaryLawful := by
  intro m hm
  cases hm with
  | comparable c hc => exact absurd hc (ha.a1 c)
  | listedClose v h1 h2 h3 => rw [hf.f7] at h1; cases h1
  | listedCloseControl v h1 h2 h3 h4 h5 h6 => rw [hf.f7] at h1; cases h1
  | appraisal v h1 h2 h3 => simp [AppraisalAllowed, OldDecree, hf.f7, hf.f2] at h2
  | appraisalAvg v₁ v₂ h1 h2 h3 h4 h5 h6 => simp [AppraisalAllowed, OldDecree, hf.f7, hf.f2] at h2
  | supplementary v h1 h2 h3 h4 => exact ⟨h3, h4⟩
  | rate r h1 h2 => simp [hf.f3] at h1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17457
    form := .transfer
    actDate := 19990605
    price := 1310
    qty := 1261000
    asset := .unlistedShare }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro c hc
  simp [ComparableOk, model, World.base] at hc

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2006Du8648
