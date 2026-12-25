import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2023-06-29 선고 2023두34637 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-06-29_2023두34637.md` (sha256 `fa4cafd22c22149e…`).
문장 대장: `docs/pit104/ledger/2023두34637.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2023Du34637

namespace I1

/-!
## 쟁점 2023두34637-1 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s48] 원문: "이 사건 각 농지는 여전히 비사업용 토지로 볼 수 있다"

이 판결이 스스로 세운 법리로 증명함: use_restricted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "‘이 사건 각 토지는 비사업용 토지에 해당하여 양도소득세 산정 시 장기보유 특별공제를 배제하고 중과세율을 적용하여야 한다.’는 세무조사 결과에 따라" -/
  f1 : w.applied = .nonBusinessLand
  /-- [s48] 원문: "2016. 4. 29. 양도일" -/
  f2 : w.transferDate = some 20160429
  /-- [s15] 원문: "망인과 원고들은 2015. 12. 1. 이 사건 각 토지를 주식회사 대농에 합계 약 696억 원에 매도" -/
  f3 : w.asset = .realEstate
  /-- [s39] 원문: "이 사건 각 농지는 사실상의 현황은 물론 공부상의 등재현황 모두 지목이 ‘전’" -/
  f4 : w.landUse = .farmland
  /-- [s46] 원문: "망인은 이 사건 각 토지가 도시지역에 편입되기 전에 이를 매수하였고, 이후 망인과 원고들은 이 사건 각 농지의 소재지에 거주하거나 스스로 경작하지 않았으며" -/
  f5 : w.absenteeThroughout = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "이 사건 각 농지는 비사업용 토지 제외사유로서 구 소득세법 제104조의3 제2항, 같은 법 시행령 제168조의14 제1항 제1호에서 규정한 ‘법령에 따라 사용이 금지 또는 제한된 토지’에 해당한다고 보기 어렵다" -/
  a1 : ¬ w.useRestricted
  /-- [s48] 원문: "그 나머지 기간에 의하더라도 구 소득세법 시행령 제168조의6 제1호에서 정한 비사업용 토지의 기간기준을 전부 충족하므로" -/
  a2 : ¬ w.periodShort

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Applies w := by
  rw [applies_nonBusiness hf.f1]
  refine ⟨?_, hf.f3, Or.inl ⟨hf.f4, hf.f5⟩⟩
  simp [Since, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .nonBusinessLand
    transferDate := some 20160429
    asset := .realEstate
    landUse := .farmland
    absenteeThroughout := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023두34637-2 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s21] 원문: "이 사건 각 처분 중 임야에 관한 양도소득세 부분은 적법하다고 판단하였다"

**미증명** (no_facts): (1) 임야가 제104조의3 제1항 제2호의 토지에 해당한 기간이 시행령 제168조의6의 기간기준을 채운다는 구절이 없다. s21은 '제104조의3 제1항 제2호 본문에서 정한 비사업용 토지에 해당하고'라고만 하여, 이것을 itemPeriod로 받으면 결론을 되풀이하게 된다. (2) 임야의 양도일을 하루로 말하는 구절은 없다. s15는 2015. 12. 1. 매도, 2016. 4. 29. 소유권이전등기라고만 적고, '2016. 4. 29. 양도일'(s42, s48)은 농지에 관한 말이다. 양도 연도는 s17(2016년 귀속)로 정해지므로 2006. 1. 1. 이후 양도와 양도 자산은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "‘이 사건 각 토지는 비사업용 토지에 해당하여 양도소득세 산정 시 장기보유 특별공제를 배제하고 중과세율을 적용하여야 한다.’는 세무조사 결과에 따라" -/
  f1 : w.applied = .nonBusinessLand
  /-- [s15] 원문: "망인과 원고들은 2015. 12. 1. 이 사건 각 토지를 주식회사 대농에 합계 약 696억 원에 매도" -/
  f2 : w.asset = .realEstate
  /-- [s9] 원문: "지목별로 ‘이 사건 각 농지’, ‘이 사건 각 임야’라 통칭한다" -/
  f3 : w.landUse = .forest
  /-- [s17] 원문: "2016년 귀속 양도소득세" -/
  f4 : ∃ t, w.transferDate = some t ∧ 20160101 ≤ t ∧ t < 20170101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "제168조의14 제1항 제1호 등 관계 법령에 따라 이 사건 각 임야를 비사업용 토지로 보지 않아야 할 법령상·사실상의 부득이한 사유가 있다고 인정하기 어렵다" -/
  a1 : ¬ (w.useRestricted ∨ w.otherExcuse)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Since w 20060101 ∧ w.asset = .realEstate := by
  obtain ⟨t, ht, lo, _⟩ := hf.f4
  refine ⟨?_, hf.f2⟩
  simp only [Since, ht]
  exact Nat.le_trans (by decide) lo

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .nonBusinessLand
    asset := .realEstate
    landUse := .forest
    transferDate := some 20160429 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ⟨20160429, ?_, ?_, ?_⟩⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Rate.Cases.C2023Du34637
