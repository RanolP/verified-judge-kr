import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2025-02-13 선고 2022두55606 (증여세부과처분취소[증여받은 아파트의 가액을 비교대상 아파트의 가액에 의하여 평가하기 위한 요건이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2022두55606.md` (sha256 `abdcef06d78239dd…`).
원심: 서울고등법원 2022-08-24 선고 2022누35741, precedent-kr `세무/하급심/서울고등법원_2022-08-24_2022누35741.md` (sha256 `273aae5ec6615017…`).
제1심: 서울행정법원 2022-02-08 선고 2021구합63181, precedent-kr `세무/하급심/서울행정법원_2022-02-08_2021구합63181.md` (sha256 `b2f716236a3044d2…`).
문장 대장: `docs/inh60/ledger/2022두55606.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2022Du55606

namespace I1

/-!
## 쟁점 2022두55606-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "원고의 주장을 배척한 것은 정당하고, 거기에 상고이유 주장과 같이 구 상증세법 시행규칙 제15조 제3항 제1호의 해석에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_conflict): 하급심(b10-b12, b47)으로 사실을 채우면 규칙은 법원과 반대 결론을 낸다. 쓴 가액은 증여일 2년 전(2017. 3. 18.)의 유사 재산 매매이고 원고는 신고(2019. 4. 17.)를 했는데, MarketValue.similarOut은 신고하지 않은 경우에만 열리고 similar는 평가기간 안만 받는다(시행령 제49조 제4항 괄호의 해석). 법원은 처분을 적법하다고 했고 이 점은 판단하지 않았다. 사람이 정해야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [제1심 서울행정법원 2022-02-08 선고 2021구합63181 · b10] 원문: "원고의 부모는 2019. 3. 14. 원고에게 이 사건 아파트에 대한 자신들 명의 공유지분을 각각 증여하고"
  상급심에서 파기·배척되지 않음: 처분의 경위와 인정사실이다. 상고이유는 시행규칙 제15조 제3항 제1호의 해석과 효력만 다투었다(s8-s17). -/
  f2 : w.cause = .gift ∧ w.baseDate = 20190314
  /-- [제1심 서울행정법원 2022-02-08 선고 2021구합63181 · b10] 원문: "원고는 2019. 4. 17. 피고에게"
  상급심에서 파기·배척되지 않음: 처분의 경위와 인정사실이다. 상고이유는 시행규칙 제15조 제3항 제1호의 해석과 효력만 다투었다(s8-s17). -/
  f3 : w.filedOn = some 20190417
  /-- [제1심 서울행정법원 2022-02-08 선고 2021구합63181 · b12] 원문: "2017. 3. 18.자 매매가액인 2,175,000,000원이라고 보아"
  상급심에서 파기·배척되지 않음: 처분의 경위와 인정사실이다. 상고이유는 시행규칙 제15조 제3항 제1호의 해석과 효력만 다투었다(s8-s17). -/
  f4 : w.method = .market ∧ w.asset = .apartment ∧ w.used ≠ [] ∧ ∀ e, e ∈ w.used → e.kind = .sale ∧ e.own = false ∧ e.date = some 20170318 ∧ e.amount = 2175000000
  /-- [제1심 서울행정법원 2022-02-08 선고 2021구합63181 · b47] 원문: "그 가격 차이가 약 4.08%인 사실, 이 사건 아파트와 비교대상 아파트는 같은 동에 있고 그 전용면적이 동일한 사실"
  상급심에서 파기·배척되지 않음: 처분의 경위와 인정사실이다. 상고이유는 시행규칙 제15조 제3항 제1호의 해석과 효력만 다투었다(s8-s17). -/
  f5 : ∀ e, e ∈ w.used → ∃ a, e.apt = some a ∧ a.sameComplex = true ∧ a.areaDiffPermille ≤ 50 ∧ a.priceDiffPermille ≤ 50

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = .market ∧ ∀ e, e ∈ w.used → Similar w e := by
  refine ⟨hf.f4.1, fun e he => Or.inl ⟨by rw [hf.f2.2]; decide, hf.f4.2.1, ?_⟩⟩
  exact hf.f5 e he

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20190314
    filedOn := some 20190417
    asset := .apartment
    method := .market
    used := [{ kind := .sale, amount := 2175000000, date := some 20170318, own := false, committee := true, apt := some ⟨true, 0, 40⟩ }] }

theorem consistent : Findings model := by
  have mem : ∀ e, e ∈ model.used → e = { kind := .sale, amount := 2175000000, date := some 20170318, own := false, committee := true, apt := some ⟨true, 0, 40⟩ } := fun e he => List.mem_singleton.mp he
  exact ⟨rfl, ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl, fun h => (nomatch h), fun e he => by rw [mem e he]; exact ⟨rfl, rfl, rfl, rfl⟩⟩,
    fun e he => by rw [mem e he]; exact ⟨_, rfl, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2022Du55606
