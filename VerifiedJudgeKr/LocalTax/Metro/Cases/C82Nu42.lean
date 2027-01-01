import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1982-06-22 선고 82누42 (등록세추징과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-06-22_82누42.md` (sha256 `d2dfaa4cd7e70767…`).
원심: 서울고등법원 1981-12-15 선고 81구456, precedent-kr `세무/하급심/서울고등법원_1981-12-15_81구456.md` (sha256 `5f466b9299c139fb…`).
문장 대장: `docs/metro13/ledger/82누42.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu42

namespace I1

/-!
## 쟁점 82누42-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s13] 원문: "이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: resale_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s13] 원문: "법인 등의 설립, 설치, 전입에 따른 부동산등기인가 또는 그 설립, 설치, 전입 이후의 부동산등기인가의 여부에" -/
  f3 : w.basis = .metroCorp
  /-- [s13] 원문: "이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고" -/
  f4 : w.tax = .registration
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a26] 원문: "같은법 시행령(1979. 4. 27. 공포 대통령령 제9,439호) 제102조 제2항"
  상급심이 수긍함: [s13] "중과세 대상이 된다고 하여 한 이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고" -/
  f5 : w.decreeAsOf = some 9439
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a8] 원문: "서울특별시내에서 설립되어 1975. 3. 31. 설립등기를 마치고"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f6 : w.eventKind = .establishment ∧ w.eventDate = some 19750331 ∧ w.eventPlace = some .seoul
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a8] 원문: "1979. 4.께 별지목록기재 상가 건물을 건축준공하여"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f7 : ∃ d, w.acqDate = some d ∧ 19790401 ≤ d ∧ d ≤ 19790430
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a8] 원문: "1979. 12.께 그에 관한 소유권 보존등기를 함에 있어"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f8 : ∃ d, w.regDate = some d ∧ 19791201 ≤ d ∧ d ≤ 19791231
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a8] 원문: "별지목록기재 상가 건물을 건축준공하여 그 입주자들에 대한 분양의 필요로 1979. 12.께 그에 관한 소유권 보존등기를 함에"
  상급심이 수긍함: [s13] "이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고" -/
  f9 : w.usePurpose = some .buildAndSell

theorem holding (w : World) (hf : Findings w) : Removed w := by
  exact Or.inr (Or.inl ⟨⟨hf.f3, hf.f4⟩, Or.inl ⟨9439, hf.f5, by decide⟩, hf.f9⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9439
    eventDate := some 19750331
    eventPlace := some .seoul
    acqDate := some 19790401
    regDate := some 19791201
    usePurpose := some .buildAndSell }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, ⟨19790401, rfl, by decide, by decide⟩, ⟨19791201, rfl, by decide, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu42
