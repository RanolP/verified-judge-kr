import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1984-06-12 선고 83누357 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-12_83누357.md` (sha256 `20694d24123008bd…`).
원심: 대구고등법원 1983-05-10 선고 82구211, precedent-kr `세무/하급심/대구고등법원_1983-05-10_82구211.md` (sha256 `2348fe5210a6909b…`).
문장 대장: `docs/metro13/ledger/83누357.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C83Nu357

namespace I1

/-!
## 쟁점 83누357-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s18] 원문: "직접 그 업무에 사용하기 위하여 취득하는 부동산등기로서 등록세중과세대상이 되는 등기에 해당된다"

이 판결이 스스로 세운 법리로 증명함: staff_housing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "동법시행령(1981.12.31 대통령령 10663호로써 개정전) 제102조 제2항" -/
  f2 : w.decreeBefore = some 10663
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s17] 원문: "위 지방세법 제138조 제1항 제3호 및" -/
  f4 : w.basis = .metroCorp
  /-- [s18] 원문: "등록세중과세대상이 되는 등기에 해당된다" -/
  f5 : w.tax = .registration
  /-- [s16] 원문: "원고 회사의 분사무소 이전후 5년 이내에 한 이 사건 부동산에 관한 소유권이전등기는" -/
  f6 : w.eventKind = .relocation
  /-- [원심 대구고등법원 1983-05-10 선고 82구211 · a9] 원문: "동년 10. 10. 이에 관하여 소유권이전등기를 경료하였는데"
  상급심에서 파기·배척되지 않음: 처분의 내용으로 인정한 사실이다. 대법원이 파기한 것은 업무용 여부의 판단이고 등기일은 다투지 않았다. -/
  f7 : w.regDate = some 19811010
  /-- [s8] 원문: "원고는 원심판시의 이 사건 부동산을 소속임직원의 주거용으로 취득한 사실을 인정한 다음" -/
  f8 : w.usePurpose = some .staffHousing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고 회사의 분사무소 이전후 5년 이내에 한 이 사건 부동산에 관한 소유권이전등기는" -/
  a1 : Within5y w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Scope w := by
  refine Or.inl (Or.inr (Or.inr (Or.inl ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨19811010, by simp [taxDate, hf.f5, hf.f7], by decide⟩, ?_, ha.a1, by simp [hf.f8, UseQualifies]⟩)))
  exact ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19811010, by simp [taxDate, hf.f5, hf.f7], by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 10663
    eventKind := .relocation
    eventDate := some 19780101
    acqDate := some 19800101
    regDate := some 19811010
    usePurpose := some .staffHousing }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨19780101, 19800101, rfl, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C83Nu357
