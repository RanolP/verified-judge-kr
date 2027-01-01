import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-01-13 선고 2003두13267 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-13_2003두13267.md` (sha256 `2c8e18ecd40df02b…`).
원심: 서울고등법원 2003-10-17 선고 2003누2689, precedent-kr `세무/하급심/서울고등법원_2003-10-17_2003누2689.md` (sha256 `dfcf82238cba31a7…`).
문장 대장: `docs/cit52/ledger/2003두13267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2003Du13267

namespace I1

/-!
## 쟁점 2003두13267-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "이 사건 주식이 시행령 제46조 제2항 제3호 소정의 ‘무수익자산’에 해당하지 않는다고 한 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제3호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "원고가 1997. 5. 23. 특수관계자인 소외 2로부터 소외 3 회사 발행 주식 3,862,000주(이하 ‘이 사건 주식’이라 한다)를 193억 1,000만 원에 매수" -/
  f3 : w.form = .purchase
  /-- [s10] 원문: "1997. 5. 23." -/
  f4 : w.actDate = 19970523
  /-- [s10] 원문: "193억 1,000만 원에 매수" -/
  f5 : w.price = 19310000000
  /-- [원심 서울고등법원 2003-10-17 선고 2003누2689 · a30] 원문: "박용학은 1996. 12. 31. 이래 1997. 6. 30.까지 원고가 발행한 보통주식 1,194,355주(발행주식총수의 약 8.3% 내지 8.0%)를 보유하고 있었다"
  상급심에서 파기·배척되지 않음: 원심 인정사실 (1)이다(a29, a30). 상고이유 제1점은 무수익자산의 법리만 다투었고, 대법원은 "원심이 확정한 사실"에 터 잡아 소외 2를 특수관계자라고 적고(s10) 상고를 기각했다(s5). 지분 보유 사실을 직접 수긍한 구절은 아니어서 수긍(affirmed)이 아니라 다투어지지 않은 사실로 적는다. -/
  f6 : ∃ h p, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some p ∧ 75 ≤ p ∧ p ≤ 85

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주식이 원고의 수익파생에 공헌하지 못하였다거나 원고의 수익과 관련이 없는 자산으로서 그 자산의 운용으로 수익을 얻을 가망성이 희박한 무수익자산에 해당한다고 보기는 어렵다" -/
  a1 : ¬ w.noYield
  /-- [s13] 원문: "특수관계 없는 제3자들 사이에서 이루어진 거래가격보다 낮은 것이어서" -/
  a2 : (∃ c, ComparableOk w c) ∧ ∀ c, ComparableOk w c → w.price < c.amount
  /-- [s16] 원문: "원고의 이 사건 주식매입 및 담보제공 행위로 인하여 소외 2가 위 주식 매매대금 상당의 이익을 분여받았다고 보기는 어렵고" -/
  a3 : ¬ Benefit w
  /-- [원심 서울고등법원 2003-10-17 선고 2003누2689 · a49] 원문: "이 사건 주식을 상속세및증여세법에 규정된 비상장주식의 평가방법에 따라 평가한"
  상급심이 수긍함: [s11] "원심의 판단은 정당하고" -/
  a4 : w.asset = .unlistedShare

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  simp only [TypeMet, hf.f3] at ht
  obtain ⟨⟨c0, h0⟩, hall⟩ := ha.a2
  rcases ht with ⟨m, hm, hlt, _⟩ | h | h
  · cases hm with
    | comparable c hc => have := hall c hc; omega
    | listedClose _ h _ _ => simp [ha.a4] at h
    | listedCloseControl _ h _ _ _ _ _ => simp [ha.a4] at h
    | appraisal _ hn _ _ => exact hn c0 h0
    | appraisalAvg _ _ hn _ _ _ _ _ => exact hn c0 h0
    | supplementary _ hn _ _ _ => exact hn c0 h0
    | rate _ hr _ => simp [hf.f3] at hr
  · exact ha.a1 h
  · exact ha.a3 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    actDate := 19970523
    tiesFromTaxpayer := [.shareholder { permille := some 80 }]
    form := .purchase
    price := 19310000000
    asset := .unlistedShare
    comparables := [{ amount := 23062165000 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨{ permille := some 80 }, 80, by simp [model, World.base], rfl, by decide, by decide⟩⟩, ⟨by simp [model, World.base], ⟨⟨{ amount := 23062165000 }, by simp [ComparableOk, model]⟩, fun c hc => ?_⟩, by simp [Benefit, model, World.base], rfl⟩⟩
  have := hc.1
  simp [model] at this
  simp [this, model]

#assert_no_extra_axioms consistent

end I1

namespace I2_Ga

/-!
## 쟁점 2003두13267-2-가 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s13] 원문: "시행령 제46조 제2항 제4호 소정의 자산을 시가를 초과하여 매입한 것에 해당한다고 보기는 어렵다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제3호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s13] 원문: "원고는 1997. 5. 23. 소외 2로부터 이 사건 주식 전부를 193억 1,000만 원에 매수하였고" -/
  f3 : w.form = .purchase
  /-- [s13] 원문: "1997. 5. 23." -/
  f4 : w.actDate = 19970523
  /-- [s13] 원문: "193억 1,000만 원에 매수" -/
  f5 : w.price = 19310000000
  /-- [원심 서울고등법원 2003-10-17 선고 2003누2689 · a30] 원문: "박용학은 1996. 12. 31. 이래 1997. 6. 30.까지 원고가 발행한 보통주식 1,194,355주(발행주식총수의 약 8.3% 내지 8.0%)를 보유하고 있었다"
  상급심에서 파기·배척되지 않음: 원심 인정사실 (1)이다(a29). 상고이유 제2점은 고가매입·이익분여의 법리와 사실인정을 다투었으나 대법원은 "원심이 확정한 사실"(s13)에 터 잡아 판단했고, 소외 2를 특수관계자라고 했으며(s10) 상고를 기각했다. -/
  f7 : ∃ h p, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some p ∧ 75 ≤ p ∧ p ≤ 85

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주식이 원고의 수익파생에 공헌하지 못하였다거나 원고의 수익과 관련이 없는 자산으로서 그 자산의 운용으로 수익을 얻을 가망성이 희박한 무수익자산에 해당한다고 보기는 어렵다" -/
  a1 : ¬ w.noYield
  /-- [s13] 원문: "특수관계 없는 제3자들 사이에서 이루어진 거래가격보다 낮은 것이어서" -/
  a2 : (∃ c, ComparableOk w c) ∧ ∀ c, ComparableOk w c → w.price < c.amount
  /-- [s16] 원문: "원고의 이 사건 주식매입 및 담보제공 행위로 인하여 소외 2가 위 주식 매매대금 상당의 이익을 분여받았다고 보기는 어렵고" -/
  a3 : ¬ Benefit w
  /-- [원심 서울고등법원 2003-10-17 선고 2003누2689 · a49] 원문: "이 사건 주식을 상속세및증여세법에 규정된 비상장주식의 평가방법에 따라 평가한"
  상급심이 수긍함: [s11] "원심의 판단은 정당하고" -/
  a4 : w.asset = .unlistedShare

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  simp only [TypeMet, hf.f3] at ht
  obtain ⟨⟨c0, h0⟩, hall⟩ := ha.a2
  rcases ht with ⟨m, hm, hlt, _⟩ | h | h
  · cases hm with
    | comparable c hc => have := hall c hc; omega
    | listedClose _ h _ _ => simp [ha.a4] at h
    | listedCloseControl _ h _ _ _ _ _ => simp [ha.a4] at h
    | appraisal _ hn _ _ => exact hn c0 h0
    | appraisalAvg _ _ hn _ _ _ _ _ => exact hn c0 h0
    | supplementary _ hn _ _ _ => exact hn c0 h0
    | rate _ hr _ => simp [hf.f3] at hr
  · exact ha.a1 h
  · exact ha.a3 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    actDate := 19970523
    tiesFromTaxpayer := [.shareholder { permille := some 80 }]
    form := .purchase
    price := 19310000000
    asset := .unlistedShare
    comparables := [{ amount := 23062165000 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨{ permille := some 80 }, 80, by simp [model, World.base], rfl, by decide, by decide⟩⟩, ⟨by simp [model, World.base], ⟨⟨{ amount := 23062165000 }, by simp [ComparableOk, model]⟩, fun c hc => ?_⟩, by simp [Benefit, model, World.base], rfl⟩⟩
  have := hc.1
  simp [model] at this
  simp [this, model]

#assert_no_extra_axioms consistent

end I2_Ga

namespace I2_Na

/-!
## 쟁점 2003두13267-2-나 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s17] 원문: "원심의 위와 같은 증거취사와 사실인정 및 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제9호" -/
  f2 : w.decreeBefore = some 15970
  /-- [원심 서울고등법원 2003-10-17 선고 2003누2689 · a30] 원문: "박용학은 1996. 12. 31. 이래 1997. 6. 30.까지 원고가 발행한 보통주식 1,194,355주(발행주식총수의 약 8.3% 내지 8.0%)를 보유하고 있었다"
  상급심이 수긍함: [s17] "원심의 위와 같은 증거취사와 사실인정 및 판단은 정당한 것으로 수긍이 가고" -/
  f3 : ∃ h p, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some p ∧ 75 ≤ p ∧ p ≤ 85
  /-- [s13] 원문: "원고는 1997. 5. 23. 소외 2로부터 이 사건 주식 전부를 193억 1,000만 원에 매수하였고" -/
  f4 : w.form = .purchase
  /-- [s13] 원문: "193억 1,000만 원에 매수" -/
  f5 : w.price = 19310000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주식이 원고의 수익파생에 공헌하지 못하였다거나 원고의 수익과 관련이 없는 자산으로서 그 자산의 운용으로 수익을 얻을 가망성이 희박한 무수익자산에 해당한다고 보기는 어렵다" -/
  a1 : ¬ w.noYield
  /-- [s13] 원문: "특수관계 없는 제3자들 사이에서 이루어진 거래가격보다 낮은 것이어서" -/
  a2 : (∃ c, ComparableOk w c) ∧ ∀ c, ComparableOk w c → w.price < c.amount
  /-- [s16] 원문: "원고의 이 사건 주식매입 및 담보제공 행위로 인하여 소외 2가 위 주식 매매대금 상당의 이익을 분여받았다고 보기는 어렵고" -/
  a3 : ¬ Benefit w
  /-- [원심 서울고등법원 2003-10-17 선고 2003누2689 · a49] 원문: "이 사건 주식을 상속세및증여세법에 규정된 비상장주식의 평가방법에 따라 평가한"
  상급심이 수긍함: [s11] "원심의 판단은 정당하고" -/
  a4 : w.asset = .unlistedShare

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  simp only [TypeMet, hf.f4] at ht
  obtain ⟨⟨c0, h0⟩, hall⟩ := ha.a2
  rcases ht with ⟨m, hm, hlt, _⟩ | h | h
  · cases hm with
    | comparable c hc => have := hall c hc; omega
    | listedClose _ h _ _ => simp [ha.a4] at h
    | listedCloseControl _ h _ _ _ _ _ => simp [ha.a4] at h
    | appraisal _ hn _ _ => exact hn c0 h0
    | appraisalAvg _ _ hn _ _ _ _ _ => exact hn c0 h0
    | supplementary _ hn _ _ _ => exact hn c0 h0
    | rate _ hr _ => simp [hf.f4] at hr
  · exact ha.a1 h
  · exact ha.a3 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    tiesFromTaxpayer := [.shareholder { permille := some 80 }]
    form := .purchase
    price := 19310000000
    asset := .unlistedShare
    comparables := [{ amount := 23062165000 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨{ permille := some 80 }, 80, by simp [model, World.base], rfl, by decide, by decide⟩, rfl, rfl⟩, ⟨by simp [model, World.base], ⟨⟨{ amount := 23062165000 }, by simp [ComparableOk, model]⟩, fun c hc => ?_⟩, by simp [Benefit, model, World.base], rfl⟩⟩
  have := hc.1
  simp [model] at this
  simp [this, model]

#assert_no_extra_axioms consistent

end I2_Na

end VJK.CIT52.Cases.C2003Du13267
