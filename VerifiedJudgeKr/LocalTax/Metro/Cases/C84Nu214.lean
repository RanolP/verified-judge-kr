import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1984-12-11 선고 84누214 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누214.md` (sha256 `79a7122ee37c3562…`).
문장 대장: `docs/metro13/ledger/84누214.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu214

namespace I1

/-!
## 쟁점 84누214-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "그 취득등기는 위 중과세대상이 되는 것이라 할 것"

**미증명** (no_facts): (1) 판결문에 아파트의 취득일(매입일)이 없고 등기일(1980. 1. 11.)만 있어 Within5y를 날짜로 끌어낼 수 없고, 법원이 '5년 이내 취득'이라고 판단한 구절도 없다('지점설치 이후의 부동산등기에 해당'은 피고의 처분 이유다). (2) 그 지점이 인적·물적 설비를 갖춘 사무소라는 판단(branchSubstance) 구절이 없어 TriggerMet도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "동법시행령(1979.12.31 대통령령 제9702호) 제102조 제2항" -/
  f3 : w.decreeAsOf = some 9702
  /-- [s7] 원문: "그 소유권이전등기를 경료하면서 그 등록세로서" -/
  f4 : w.tax = .registration
  /-- [s9] 원문: "동법 제138조 제1항 제3호" -/
  f5 : w.basis = .metroCorp
  /-- [s7] 원문: "원고가 1975.6.5 부산직할시내에 원고회사 지점을 설치하고" -/
  f6 : w.eventKind = .branch
  /-- [s7] 원문: "원고가 1975.6.5 부산직할시내에 원고회사 지점을 설치하고" -/
  f7 : w.eventDate = some 19750605
  /-- [s7] 원문: "원고가 1975.6.5 부산직할시내에 원고회사 지점을 설치하고" -/
  f8 : w.eventPlace = some .busan
  /-- [s7] 원문: "동 시내 소재 이 사건 부동산인 아파트 2가구분을 매입하여" -/
  f9 : w.propPlace = some .busan
  /-- [s7] 원문: "1980.1.11 그 소유권이전등기를 경료하면서" -/
  f10 : w.regDate = some 19800111

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이는 법인이 직접 그 업무에 사용하기 위한 고정재산적 성질을 가진 부동산으로서" -/
  a1 : w.ownUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldRegime w ∧ Off w 11751 19850826 ∧ On w 8697 19770920 ∧ w.ownUse ∧ InMetro w .busan := by
  have ht : taxDate w = some 19800111 := by simp [taxDate, hf.f4, hf.f10]
  refine ⟨⟨hf.f5, hf.f4⟩, Or.inr ⟨19800111, ht, by decide⟩, ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19800111, ht, by decide⟩⟩, ha.a1, ?_, Or.inr ⟨19800111, ht, by decide⟩⟩
  intro h
  have := h.2
  rw [hf.f4] at this
  cases this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9702
    eventKind := .branch
    eventDate := some 19750605
    eventPlace := some .busan
    propPlace := some .busan
    regDate := some 19800111
    ownUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu214
