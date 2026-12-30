import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2025-03-13 선고 2023두48445 (학교용지부담금부과처분취소[주택법에 따른 개발사업의 개발사업시행자에게 학교용지부담금을 부과한 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-03-13_2023두48445.md` (sha256 `f5ecb3fc2556036f…`).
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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2020. 6. 12. 주택법 제15조 제1항에 따라" -/
  f1 : w.schoolAct = some .original
  /-- [s10] 원문: "총 384세대의 아파트 5동을 건축하는 내용" -/
  f2 : w.households = some 384

theorem holding (w : World) (hf : Findings w) : ¬ MustSubtractExisting w := by
  simp [MustSubtractExisting, NoIncreaseRenewal, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .original
    households := some 384 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023두48445-2 — 보정용

법원의 결론: 학교용지부담금을 부과할 수 있다(또는 다툰 요건을 갖췄다)
[s36] 원문: "주택법에 따른 개발사업분에 대한 부담금은 학교용지법 제5조 제1항 본문에 따라 부과·징수되면 충분하다"

**미증명** (no_facts): 순환: 단서가 주택법 사업분에 적용되지 않는다는 것(¬ ExcludedUnits)이 다툰 결론이라 전제로 받지 않았다. 조합원 분양분이 있다는 사실은 이 판결문에 없고(판결은 조합원 분양분을 따로 말하지 않고 주택법 사업분 전체에 단서가 적용되지 않는다고 했다), 기부채납 여부를 말한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2020. 6. 12. 주택법 제15조 제1항에 따라 이 사건 사업구역 지상에 총 384세대의 아파트 5동을 건축하는 내용 등으로 사업계획승인" -/
  f1 : w.schoolAct = some .original
  /-- [s10] 원문: "2020. 6. 12. 주택법 제15조 제1항에 따라 이 사건 사업구역 지상에 총 384세대의 아파트 5동을 건축하는 내용 등으로 사업계획승인" -/
  f2 : w.schoolApproval = some 20200612
  /-- [s10] 원문: "2020. 9. 17. 주택법 제54조 제1항에 따라 입주자모집 승인을 받았다" -/
  f3 : w.saleNotice = some 20200917
  /-- [s10] 원문: "총 384세대의 아파트 5동을 건축하는 내용" -/
  f4 : w.households = some 384
  /-- [s12] 원문: "2021. 6. 16. 원고에 대하여" -/
  f5 : w.schoolImposed = some 20210616

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ListedProject w ∧ HouseholdsMet w := by
  refine ⟨?_, 384, 20200612, 20200917, hf.f4, hf.f2, hf.f3, by decide⟩
  simp only [ListedProject, hf.f1]
  exact ⟨_, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .original
    schoolApproval := some 20200612
    saleNotice := some 20200917
    households := some 384
    schoolImposed := some 20210616 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C2023Du48445
