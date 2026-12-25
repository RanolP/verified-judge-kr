import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2013-02-15 선고 2012두6407 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-15_2012두6407.md` (sha256 `0610f3df64265723…`).
원심: 서울고등법원 2012-01-31 선고 2011누12025, precedent-kr `세무/하급심/서울고등법원_2012-01-31_2011누12025.md` (sha256 `45e494927881014d…`).
제1심: 수원지방법원 2011-02-17 선고 2010구합11857, precedent-kr `세무/하급심/수원지방법원_2011-02-17_2010구합11857.md` (sha256 `e1a4a6e8b6e877e8…`).
문장 대장: `docs/metro13/ledger/2012두6407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2012Du6407

namespace I2

/-!
## 쟁점 2012두6407-2 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s19] 원문: "이 사건 각 토지 중 판매시설의 부지 지분이 구 지방세법 제138조 제1항에 의한 등록세 중과세 대상이 된다"

**미증명** (rule_gap): 법원은 주택건설용 토지 가운데 판매시설 부지로 겸용되는 지분이 겸용 개시(착공) 때 중과 대상이 된다고 했다(구 시행령 제104조의2 제2항 제3호 (나)목, 구 법 제150조의2 제2항). 규칙은 겸용 지분의 중과와 면적 안분을 옮기지 않았다. 또 본문 요건 가운데 부동산 소재지가 대도시 안이라는 문장과 그 토지가 법인과 관계되어 취득되었다는(related) 판단 문장이 판결문에 없어 PropOk와 Scope를 끌어낼 수 없다. 설립 요건, 5년 이내 취득, 제외 업종 직접 사용이 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2009. 2. 6. 법률 제9433호로 개정되기 전의 것) 제138조 제1항" -/
  f1 : w.lawBefore = some 9433
  /-- [m1] 원문: "구 지방세법 시행령(2009. 5. 6. 대통령령 제21480호로 개정되기 전의 것) 제101조 제1항 제5호" -/
  f2 : w.decreeBefore = some 21480
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s19] 원문: "이 사건 각 토지 중 판매시설의 부지 지분이 구 지방세법 제138조 제1항에 의한 등록세 중과세 대상이 된다" -/
  f4 : w.basis = .metroCorp
  /-- [s19] 원문: "이 사건 각 토지 중 판매시설의 부지 지분이 구 지방세법 제138조 제1항에 의한 등록세 중과세 대상이 된다" -/
  f5 : w.tax = .registration
  /-- [s18] 원문: "원고는 2006. 3. 21. 대도시 내에 설립된 법인으로서" -/
  f6 : w.eventKind = .establishment
  /-- [s18] 원문: "원고는 2006. 3. 21. 대도시 내에 설립된 법인으로서" -/
  f7 : w.eventDate = some 20060321
  /-- [s18] 원문: "원고는 2006. 3. 21. 대도시 내에 설립된 법인으로서" -/
  f8 : w.eventPlace = some .seoul ∨ w.eventPlace = some .capital
  /-- [s18] 원문: "2006. 6. 15.부터 2007. 7. 12.까지 이 사건 각 토지를 취득하여 소유권이전등기를 마친 사실" -/
  f9 : ∃ d, w.acqDate = some d ∧ 20060615 ≤ d ∧ d ≤ 20070712
  /-- [s18] 원문: "2006. 6. 15.부터 2007. 7. 12.까지 이 사건 각 토지를 취득하여 소유권이전등기를 마친 사실" -/
  f10 : ∃ d, w.regDate = some d ∧ 20060615 ≤ d ∧ d ≤ 20070712

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "그에 관하여 판매시설 부지로의 겸용이 개시되었다고 할 수 있으므로" -/
  a1 : ¬ w.directUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ Within5y w ∧ ¬ ExemptUse w := by
  obtain ⟨a, ha1, ha2, ha3⟩ := hf.f9
  obtain ⟨r, hr1, hr2, hr3⟩ := hf.f10
  refine ⟨?_, ⟨20060321, a, hf.f7, ha1, Nat.le_trans (by decide) ha2, Nat.le_trans ha3 (by decide)⟩, fun h => ha.a1 h.2⟩
  simp only [TriggerMet, hf.f6]
  rcases hf.f8 with h | h
  · exact ⟨.seoul, h, trivial⟩
  · refine ⟨.capital, h, Or.inr ⟨?_, Or.inl ⟨r, ?_, Nat.le_trans (by decide) hr2⟩⟩⟩
    · simp [decreeHas, hf.f2]
    · simp [taxDate, hf.f5, hr1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9433
    decreeBefore := some 21480
    eventDate := some 20060321
    eventPlace := some .seoul
    acqDate := some 20060615
    regDate := some 20060615 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, Or.inl rfl, ⟨20060615, rfl, by decide, by decide⟩, ⟨20060615, rfl, by decide, by decide⟩⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2012두6407-3 — 보정용

법원의 결론: 중과하지 않는다
[s19] 원문: "그 전체가 구 지방세법 제138조 제1항에 의한 등록세 중과세 대상에서 제외되지만"

**미증명** (no_facts): 하급심(b12)으로 원고가 등록 주택건설사업자라는 것(exemptIndustry)은 채웠다. 주거 부분을 그 업종에 직접 사용(취득 후 3년 이내 착공)했다는 요건은 착공일이 환송 후 심리 대상(s25)이어서 directUse를 받지 않았다. 또 Excepted w에는 ¬Recaptured가 필요한데 "기한 안에 썼다"를 말할 원자 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2009. 2. 6. 법률 제9433호로 개정되기 전의 것) 제138조 제1항" -/
  f1 : w.lawBefore = some 9433
  /-- [m1] 원문: "구 지방세법 시행령(2009. 5. 6. 대통령령 제21480호로 개정되기 전의 것) 제101조 제1항 제5호" -/
  f2 : w.decreeBefore = some 21480
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s19] 원문: "이 사건 각 토지 중 판매시설의 부지 지분이 구 지방세법 제138조 제1항에 의한 등록세 중과세 대상이 된다" -/
  f4 : w.basis = .metroCorp
  /-- [s19] 원문: "이 사건 각 토지 중 판매시설의 부지 지분이 구 지방세법 제138조 제1항에 의한 등록세 중과세 대상이 된다" -/
  f5 : w.tax = .registration
  /-- [s18] 원문: "원고는 2006. 3. 21. 대도시 내에 설립된 법인으로서" -/
  f6 : w.eventKind = .establishment
  /-- [s18] 원문: "원고는 2006. 3. 21. 대도시 내에 설립된 법인으로서" -/
  f7 : w.eventDate = some 20060321
  /-- [s18] 원문: "원고는 2006. 3. 21. 대도시 내에 설립된 법인으로서" -/
  f8 : w.eventPlace = some .seoul ∨ w.eventPlace = some .capital
  /-- [s18] 원문: "2006. 6. 15.부터 2007. 7. 12.까지 이 사건 각 토지를 취득하여 소유권이전등기를 마친 사실" -/
  f9 : ∃ d, w.acqDate = some d ∧ 20060615 ≤ d ∧ d ≤ 20070712
  /-- [s18] 원문: "2006. 6. 15.부터 2007. 7. 12.까지 이 사건 각 토지를 취득하여 소유권이전등기를 마친 사실" -/
  f10 : ∃ d, w.regDate = some d ∧ 20060615 ≤ d ∧ d ≤ 20070712

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [제1심 수원지방법원 2011-02-17 선고 2010구합11857 · b12] 원문: "국토해양부에 등록된 주택건설사업을 영위하는 과정에서"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  a1 : w.exemptIndustry

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9433
    decreeBefore := some 21480
    eventDate := some 20060321
    eventPlace := some .seoul
    acqDate := some 20060615
    regDate := some 20060615
    exemptIndustry := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, Or.inl rfl, ⟨20060615, rfl, by decide, by decide⟩, ⟨20060615, rfl, by decide, by decide⟩⟩, ⟨?_⟩⟩
  exact trivial

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Metro.Cases.C2012Du6407
