import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2026-06-05 선고 2026두30078 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-06-05_2026두30078.md` (sha256 `c1e3c9d0f147bcab…`).
문장 대장: `docs/pit_onehouse/ledger/2026두30078.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2026Du30078

namespace I1

/-!
## 쟁점 2026두30078-1 — 옛 검증용(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s38] 원문: "이러한 원심의 판단에는 구 소득세법 시행령 제155조 제1항 제2호 (가)목 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: tenant_original_term
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2021. 12. 8. 법률 제18578호로 개정되기 전의 것) 제89조 제1항 제3호" -/
  f1 : w.lawBefore = some 18578
  /-- [m1] 원문: "구 소득세법 시행령(2021. 1. 5. 대통령령 제31380호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 31380
  /-- [s10] 원문: "원고는 2020. 12. 23. 위 소외인들로부터 매매대금(기존 임대차계약의 임대차보증금 제외)을 완납받고 이들 앞으로 이 사건 종전 주택에 관하여 소유권이전등기를 마쳐주었다" -/
  f3 : w.transfer = some 20201223
  /-- [s11] 원문: "원고와 그 배우자인 ○○○은 2020. 9. 7. 서울 마포구 공덕동 소재 아파트 1호실(이하 ‘이 사건 신규 주택’이라고 한다)을 매매대금 16억 3,000만 원으로 하되 이 사건 신규 주택에 관한 기존 임대차계약(임대차기간 2019. 10. 10.부터 2021. 10. 9.까지)을 승계하는 조건으로 다른 이로부터 매수하였다" -/
  f4 : ∃ a m b e, w.others = [{ how := .bought, acquired := a, movedIn := m, tenantUntil := some 20211009, bothAdjusted := b, tenantExtended := e }]
  /-- [s12] 원문: "원고와 ○○○은 2020. 11. 2. 매도인에게 매매대금(기존 임대차계약의 임대차보증금 제외)을 완납하고 이 사건 신규 주택에 대한 소유권이전등기를 마쳤다" -/
  f5 : ∀ o, o ∈ w.others → o.acquired = some 20201102
  /-- [s15] 원문: "원고와 ○○○은 2022. 6. 7. 이 사건 신규 주택으로 이사하고 전입신고를 하였다" -/
  f6 : ∀ o, o ∈ w.others → o.movedIn = some 20220607
  /-- [s16] 원문: "이 사건 신규 주택을 취득할 당시 이 사건 신규 주택과 이 사건 종전 주택은 모두 주택법 제63조의2 제1항 제1호에 따른 조정대상지역에 있었다" -/
  f7 : ∀ o, o ∈ w.others → o.bothAdjusted = true
  /-- [s8] 원문: "서울 양천구 목동 소재 아파트 1호실(이하 ‘이 사건 종전 주택’이라고 한다)" -/
  f8 : w.subject = .house ∧ w.apartment = true
  /-- [s9] 원문: "매매대금은 총 14억 5,000만 원으로 하되" -/
  f9 : w.price = some 1450000000
  /-- [s14] 원문: "기존 임차인은 2021. 3. 13. ‘임차인은 기존 임대차기간 만료일(2021. 10. 10.) 이후 계약갱신 청구 없이 2022. 6. 7. 원고와 ○○○에게 이 사건 신규 주택을 명도한다.’라는 내용의 약정" -/
  f10 : ∀ o, o ∈ w.others → o.tenantExtended = some 20220607

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  obtain ⟨a, m, b, e, ho⟩ := hf.f4
  have h5 := hf.f5
  have h6 := hf.f6
  have h7 := hf.f7
  have h10 := hf.f10
  simp [ho] at h5 h6 h7 h10
  subst h5
  subst h6
  subst h7
  subst h10
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .bought, acquired := some 20201102, movedIn := some 20220607, tenantUntil := some 20211009, bothAdjusted := true, tenantExtended := some 20220607 }
  · refine ⟨by simp [ho], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
    · intro o' ho' _
      simpa [ho] using ho'
  · rintro (⟨_, a, t, ha, ht, _, _, hw⟩ | ⟨h, _⟩ | ⟨_, h | h⟩)
    · simp at ha
      subst ha
      simp [hf.f3] at ht
      subst ht
      simp [TempWindow, On, Off, MovedBy, BeforeCut, AfterCut, plusYears, plusMonths, hf.f2, hf.f3] at hw
    · simp at h
    · simp [MarriageOk] at h
    · simp [MergeOk] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 18578
    decreeBefore := some 31380
    transfer := some 20201223
    apartment := true
    price := some 1450000000
    others := [{ how := .bought, acquired := some 20201102, movedIn := some 20220607, tenantUntil := some 20211009, bothAdjusted := true, tenantExtended := some 20220607 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨some 20201102, some 20220607, true, some 20220607, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2026Du30078
