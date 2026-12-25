import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-04-02 선고 2025두35499 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-02_2025두35499.md` (sha256 `b06d101233c50963…`).
원심: 서울고등법원 2025-09-26 선고 2024누70113, precedent-kr `세무/하급심/서울고등법원_2025-09-26_2024누70113.md` (sha256 `64190b1d1542d380…`).
제1심: 서울행정법원 2024-11-01 선고 2023구합89279, precedent-kr `세무/하급심/서울행정법원_2024-11-01_2023구합89279.md` (sha256 `1b1bcede8bd4a876…`).
문장 대장: `docs/inh60/ledger/2025두35499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2025Du35499

namespace I1

/-!
## 쟁점 2025두35499-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s22] 원문: "위와 같은 원심의 판단은 정당하고 거기에 상고이유에서 주장하는 바와 같이 위임입법의 한계에 관한 법리 등을 오해하거나 판단을 누락한 잘못이 없다"

**미증명** (no_facts): 하급심(b9-b15)으로 평가기준일, 감정의 가격산정기준일·평가서 작성일, 감정기관 수, 심의를 거친 사실은 채웠다. 남는 것은 감정가액이 객관적 교환가치를 반영한다는 판단(sound)과, 단서 경로에 필요한 가격변동의 특별한 사정이 없다는 판단(stable)이다. 대법원·원심·제1심 어디에도 이 사건 감정가액에 관해 그렇게 말하는 구절이 없다(a24는 일반론, b33은 처분이 적법하다는 결론). 그래서 MarketValue를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2023. 7. 18. 법률 제19563호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s25] 원문: "이 사건 각 처분은 애초에 이 사건 유사 주택의 거래가액이 이 사건 주택의 가액임을 전제로 한 것이 아니라 이 사건 감정가액 자체를 토대로 한 것이고" -/
  f2 : w.method = .market
  /-- [s25] 원문: "이 사건 감정가액 자체를 토대로 한 것이고" -/
  f3 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal
  /-- [s25] 원문: "이 사건 주택의 가액" -/
  f4 : w.asset = .building ∨ w.asset = .apartment
  /-- [제1심 서울행정법원 2024-11-01 선고 2023구합89279 · b9] 원문: "원고 1은 2022. 2. 23. 아버지 소외 1로부터, 원고 2는 2022. 2. 23. 어머니 소외 2로부터 서울 강남구 (도로명 주소 생략), (동호수 1 생략)[○○동, (아파트명 생략), 이하 ‘이 사건 주택’이라 한다]의 각 2분의 1 지분을 각각 증여받았다"
  상급심에서 파기·배척되지 않음: 처분의 경위(다툼 없는 사실). 상고이유는 시행령 제49조 제1항 단서의 효력과 유사재산 가액 적용을 다투었다(s8-s25). -/
  f5 : w.cause = .gift ∧ w.baseDate = 20220223
  /-- [제1심 서울행정법원 2024-11-01 선고 2023구합89279 · b13] 원문: "가격산정기준일을 2022. 2. 23.로, 감정가액평가서 작성일을 2022. 11. 2.로 하여"
  상급심에서 파기·배척되지 않음: 처분의 경위(다툼 없는 사실). 상고이유는 시행령 제49조 제1항 단서의 효력과 유사재산 가액 적용을 다투었다(s8-s25). -/
  f6 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20220223 ∧ e.date = some 20221102 ∧ e.appraisers = 2 ∧ e.committee = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = .market ∧ ¬ DeemedMarket w ∧ ∃ e, e ∈ w.used ∧ KindOk w e ∧ Stable w e ∧ e.committee = true := by
  obtain ⟨e, he, hk, ho, hasof, hd, hn, hc⟩ := hf.f6
  have hs : ¬ w.asset.isShare := by
    cases hf.f4 with
    | inl h => simp [Asset.isShare, h]
    | inr h => simp [Asset.isShare, h]
  have hl : ¬ DeemedMarket w := fun h => hs (Or.inl h.2)
  refine ⟨hf.f2, hl, e, he, ?_, Or.inl ⟨hk, by rw [hasof, hf.f5.2]⟩, hc⟩
  simp only [KindOk, hk]
  exact ⟨by omega, Or.inr hs, Or.inl (by rw [hf.f5.2]; decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20220223
    asset := .apartment
    method := .market
    used := [{ kind := .appraisal, amount := 5305000000, date := some 20221102, own := true, asOf := some 20220223, appraisers := 2, committee := true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩, Or.inr rfl, ⟨rfl, rfl⟩,
    ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025두35499-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s25] 원문: "이와 전제를 달리하는 이 부분 상고이유 주장 역시 받아들일 수 없다"

**미증명** (no_facts): 하급심(b9-b15)으로 평가기준일, 감정의 가격산정기준일·평가서 작성일, 감정기관 수, 심의를 거친 사실은 채웠다. 남는 것은 감정가액이 객관적 교환가치를 반영한다는 판단(sound)과, 단서 경로에 필요한 가격변동의 특별한 사정이 없다는 판단(stable)이다. 대법원·원심·제1심 어디에도 이 사건 감정가액에 관해 그렇게 말하는 구절이 없다(a24는 일반론, b33은 처분이 적법하다는 결론). 그래서 MarketValue를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2023. 7. 18. 법률 제19563호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s25] 원문: "이 사건 각 처분은 애초에 이 사건 유사 주택의 거래가액이 이 사건 주택의 가액임을 전제로 한 것이 아니라 이 사건 감정가액 자체를 토대로 한 것이고" -/
  f2 : w.method = .market
  /-- [s25] 원문: "이 사건 감정가액 자체를 토대로 한 것이고" -/
  f3 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal
  /-- [s25] 원문: "이 사건 주택의 가액" -/
  f4 : w.asset = .building ∨ w.asset = .apartment
  /-- [제1심 서울행정법원 2024-11-01 선고 2023구합89279 · b9] 원문: "원고 1은 2022. 2. 23. 아버지 소외 1로부터, 원고 2는 2022. 2. 23. 어머니 소외 2로부터 서울 강남구 (도로명 주소 생략), (동호수 1 생략)[○○동, (아파트명 생략), 이하 ‘이 사건 주택’이라 한다]의 각 2분의 1 지분을 각각 증여받았다"
  상급심에서 파기·배척되지 않음: 처분의 경위(다툼 없는 사실). 상고이유는 시행령 제49조 제1항 단서의 효력과 유사재산 가액 적용을 다투었다(s8-s25). -/
  f5 : w.cause = .gift ∧ w.baseDate = 20220223
  /-- [제1심 서울행정법원 2024-11-01 선고 2023구합89279 · b13] 원문: "가격산정기준일을 2022. 2. 23.로, 감정가액평가서 작성일을 2022. 11. 2.로 하여"
  상급심에서 파기·배척되지 않음: 처분의 경위(다툼 없는 사실). 상고이유는 시행령 제49조 제1항 단서의 효력과 유사재산 가액 적용을 다투었다(s8-s25). -/
  f6 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20220223 ∧ e.date = some 20221102 ∧ e.appraisers = 2 ∧ e.committee = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = .market ∧ ¬ DeemedMarket w ∧ ∃ e, e ∈ w.used ∧ KindOk w e ∧ Stable w e ∧ e.committee = true := by
  obtain ⟨e, he, hk, ho, hasof, hd, hn, hc⟩ := hf.f6
  have hs : ¬ w.asset.isShare := by
    cases hf.f4 with
    | inl h => simp [Asset.isShare, h]
    | inr h => simp [Asset.isShare, h]
  have hl : ¬ DeemedMarket w := fun h => hs (Or.inl h.2)
  refine ⟨hf.f2, hl, e, he, ?_, Or.inl ⟨hk, by rw [hasof, hf.f5.2]⟩, hc⟩
  simp only [KindOk, hk]
  exact ⟨by omega, Or.inr hs, Or.inl (by rw [hf.f5.2]; decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20220223
    asset := .apartment
    method := .market
    used := [{ kind := .appraisal, amount := 5305000000, date := some 20221102, own := true, asOf := some 20220223, appraisers := 2, committee := true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩, Or.inr rfl, ⟨rfl, rfl⟩,
    ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2025Du35499
