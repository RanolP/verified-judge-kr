import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2019-09-10 선고 2019두39918 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-09-10_2019두39918.md` (sha256 `8dd3e3db58950744…`).
문장 대장: `docs/metro13/ledger/2019두39918.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2019Du39918

namespace I1

/-!
## 쟁점 2019두39918-1 — 검증용(사후 검증)

법원의 결론: 중과하지 않는다
[s39] 원문: "이 사건 건물 부분도 대도시 중과 제외 업종에 직접 사용되는 것으로 보아 중과세율 적용의 대상에서 제외되어야 한다"

이 판결이 스스로 세운 법리로 증명함: store_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2016. 12. 27. 법률 제14475호로 개정되기 전의 것) 제13조 제2항 제1호" -/
  f1 : w.lawBefore = some 14475
  /-- [m1] 원문: "구 지방세법 시행령(2016. 12. 30. 대통령령 제27710호로 개정되기 전의 것) 제26조 제1항 제6호" -/
  f2 : w.decreeBefore = some 27710
  /-- [s41] 원문: "‘대도시에서 법인 설립 이후 취득하는 부동산에 대한 취득세 중과 제외 대상’" -/
  f3 : w.basis = .metroCorp
  /-- [s41] 원문: "‘대도시에서 법인 설립 이후 취득하는 부동산에 대한 취득세 중과 제외 대상’" -/
  f4 : w.tax = .acquisition
  /-- [s8] 원문: "원고는 2012. 10. 24. 식료품, 농수산물 및 각종 잡화류 판매업 등을 영위할 목적으로 서울 송파구 삼전동을 본점 소재지로 하여 설립된 법인이다" -/
  f5 : w.eventKind = .establishment
  /-- [s8] 원문: "원고는 2012. 10. 24." -/
  f6 : w.eventDate = some 20121024
  /-- [s8] 원문: "서울 송파구 삼전동을 본점 소재지로 하여 설립된 법인이다" -/
  f7 : w.eventPlace = some .seoul
  /-- [s9] 원문: "원고는 2013. 4. 10. 수원시 권선구 (주소 생략) 주차장용지 2,409㎡(이하 ‘이 사건 토지’라 한다)를 취득하고" -/
  f8 : w.acqDate = some 20130410
  /-- [s11] 원문: "원고는 전체 매장면적 1,616.35㎡ 중 212.3㎡(이하 ‘이 사건 건물 부분’이라 한다)를 제외한 나머지 부분에서 ‘(상호 생략)’이라는 상호로 농수산물, 공산품 등의 도·소매업을 영위하고 있다" -/
  f9 : w.industry = some .distribution
  /-- [s12] 원문: "이 사건 건물 부분을 의류나 애견용품 등의 판매점, 미용원, 일반음식점 등의 용도로 각각 임대하였다" -/
  f10 : w.useMode = some .storeLease

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  have hnew : NewRegime w := ⟨hf.f3, hf.f4⟩
  refine Or.inr ⟨hf.f3, Or.inl ⟨⟨by simp [hf.f9, IndustryListed, hnew], by simp [hf.f10, hf.f9, hnew]⟩, Or.inr (Or.inr ⟨hnew, hf.f9, hf.f10⟩), ?_⟩⟩
  rintro ⟨_, _, h, _⟩
  rcases h with h | ⟨d, hd, hlt⟩
  · simp [decreeLacks, hf.f2] at h
  · simp [taxDate, hf.f4, hf.f8] at hd
    subst hd
    exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 14475
    decreeBefore := some 27710
    tax := .acquisition
    eventDate := some 20121024
    eventPlace := some .seoul
    acqDate := some 20130410
    industry := some .distribution
    useMode := some .storeLease }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두39918-2 — 검증용(사후 검증)

법원의 결론: 중과하지 않는다
[s39] 원문: "이 사건 건물 부분도 대도시 중과 제외 업종에 직접 사용되는 것으로 보아 중과세율 적용의 대상에서 제외되어야 한다"

이 판결이 스스로 세운 법리로 증명함: store_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2016. 12. 27. 법률 제14475호로 개정되기 전의 것) 제13조 제2항 제1호" -/
  f1 : w.lawBefore = some 14475
  /-- [m1] 원문: "구 지방세법 시행령(2016. 12. 30. 대통령령 제27710호로 개정되기 전의 것) 제26조 제1항 제6호" -/
  f2 : w.decreeBefore = some 27710
  /-- [s41] 원문: "‘대도시에서 법인 설립 이후 취득하는 부동산에 대한 취득세 중과 제외 대상’" -/
  f3 : w.basis = .metroCorp
  /-- [s41] 원문: "‘대도시에서 법인 설립 이후 취득하는 부동산에 대한 취득세 중과 제외 대상’" -/
  f4 : w.tax = .acquisition
  /-- [s8] 원문: "원고는 2012. 10. 24. 식료품, 농수산물 및 각종 잡화류 판매업 등을 영위할 목적으로 서울 송파구 삼전동을 본점 소재지로 하여 설립된 법인이다" -/
  f5 : w.eventKind = .establishment
  /-- [s8] 원문: "원고는 2012. 10. 24." -/
  f6 : w.eventDate = some 20121024
  /-- [s8] 원문: "서울 송파구 삼전동을 본점 소재지로 하여 설립된 법인이다" -/
  f7 : w.eventPlace = some .seoul
  /-- [s9] 원문: "2013. 12. 30. 이 사건 토지에 지상 3층 및 옥탑 면적 합계 4,960.93㎡의 건물(이하 ‘이 사건 건물’이라 한다)을 신축하여 취득하고" -/
  f8 : w.acqDate = some 20131230
  /-- [s11] 원문: "원고는 전체 매장면적 1,616.35㎡ 중 212.3㎡(이하 ‘이 사건 건물 부분’이라 한다)를 제외한 나머지 부분에서 ‘(상호 생략)’이라는 상호로 농수산물, 공산품 등의 도·소매업을 영위하고 있다" -/
  f9 : w.industry = some .distribution
  /-- [s12] 원문: "이 사건 건물 부분을 의류나 애견용품 등의 판매점, 미용원, 일반음식점 등의 용도로 각각 임대하였다" -/
  f10 : w.useMode = some .storeLease

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  have hnew : NewRegime w := ⟨hf.f3, hf.f4⟩
  refine Or.inr ⟨hf.f3, Or.inl ⟨⟨by simp [hf.f9, IndustryListed, hnew], by simp [hf.f10, hf.f9, hnew]⟩, Or.inr (Or.inr ⟨hnew, hf.f9, hf.f10⟩), ?_⟩⟩
  rintro ⟨_, _, h, _⟩
  rcases h with h | ⟨d, hd, hlt⟩
  · simp [decreeLacks, hf.f2] at h
  · simp [taxDate, hf.f4, hf.f8] at hd
    subst hd
    exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 14475
    decreeBefore := some 27710
    tax := .acquisition
    eventDate := some 20121024
    eventPlace := some .seoul
    acqDate := some 20131230
    industry := some .distribution
    useMode := some .storeLease }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C2019Du39918
