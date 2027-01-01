import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2025-03-13 선고 2023두48445 (학교용지부담금부과처분취소[주택법에 따른 개발사업의 개발사업시행자에게 학교용지부담금을 부과한 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-03-13_2023두48445.md` (sha256 `f5ecb3fc2556036f…`).
원심: 부산고등법원(울산) 2023-06-29 선고 2022누10838, precedent-kr `일반행정/하급심/부산고등법원(울산)_2023-06-29_2022누10838.md` (sha256 `ea50403abc1731c0…`).
제1심: 울산지방법원 2022-09-01 선고 2021구합8898, precedent-kr `일반행정/하급심/울산지방법원_2022-09-01_2021구합8898.md` (sha256 `aa84b2a2b5bf6ef1…`).
문장 대장: `docs/devcharge5/ledger/2023두48445.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2023Du48445

namespace I1

/-!
## 쟁점 2023두48445-1 — 보정용

법원의 결론: 기존 세대 수를 반드시 빼야 하는 것은 아니다
[s30] 원문: "반드시 개발사업으로 인하여 증가하는 공동주택의 세대수를 기준으로 삼아야만 하는 것은 아니다"

이 판결이 스스로 세운 법리로 증명함: exhaustive_exclusions
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2020. 6. 12. 주택법 제15조 제1항에 따라" -/
  f1 : w.schoolAct = some .original

theorem holding (w : World) (hf : Findings w) : ¬ MustSubtractExisting w := by
  simp [MustSubtractExisting, NoIncreaseRenewal, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .original }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023두48445-2 — 보정용

법원의 결론: 학교용지부담금을 부과할 수 있다(또는 다툰 요건을 갖췄다)
[s36] 원문: "주택법에 따른 개발사업분에 대한 부담금은 학교용지법 제5조 제1항 본문에 따라 부과·징수되면 충분하다"

이 판결이 스스로 세운 법리로 증명함: exhaustive_exclusions
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2020. 6. 12. 주택법 제15조 제1항에 따라 이 사건 사업구역 지상에 총 384세대의 아파트 5동을 건축하는 내용 등으로 사업계획승인" -/
  f1 : w.schoolAct = some .original
  /-- [s10] 원문: "2020. 6. 12. 주택법 제15조 제1항에 따라 이 사건 사업구역 지상에 총 384세대의 아파트 5동을 건축하는 내용 등으로 사업계획승인" -/
  f2 : w.schoolApproval = some 20200612
  /-- [s10] 원문: "2020. 9. 17. 주택법 제54조 제1항에 따라 입주자모집 승인을 받았다" -/
  f3 : w.saleNotice = some 20200917
  /-- [s10] 원문: "총 384세대의 아파트 5동을 건축하는 내용" -/
  f4 : w.households = some 384
  /-- [제1심 울산지방법원 2022-09-01 선고 2021구합8898 · b12] 원문: "384세대(조합원 285세대, 일반분양 99세대)"
  상급심에서 파기·배척되지 않음: 제1심의 인정사실이다. 원심이 제1심 이유를 인용했고(a15·a16), 대법원은 부담금 산정의 법리만 파기 사유로 삼아 이 사실을 건드리지 않았다. -/
  f6 : w.unitKind = some .housingUnionMember ∨ w.unitKind = some .general
  /-- [s12] 원문: "원고로부터 이 사건 사업에 따라 건축할 아파트 384세대 전부에 관한 분양자료를 제출받고" -/
  f7 : w.schoolPayer = some .seller

theorem holding (w : World) (hf : Findings w) : w.schoolSiteDonated ≠ some true → SchoolLevy w := by
  intro hd
  refine ⟨?_, ⟨384, 20200612, 20200917, hf.f4, hf.f2, hf.f3, by decide⟩, ⟨hf.f7, 20200917, hf.f3, by decide⟩, ?_, hd⟩
  · simp only [ListedProject, hf.f1]
    exact ⟨_, hf.f2, by decide⟩
  · rcases hf.f6 with h | h <;> simp [ExcludedUnits, NoIncreaseRenewal, hf.f1, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .original
    schoolApproval := some 20200612
    saleNotice := some 20200917
    households := some 384
    unitKind := some .housingUnionMember
    schoolPayer := some .seller }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C2023Du48445
