import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2024-12-20 선고 2024구단60339 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2024-12-20_2024구단60339.md` (sha256 `69afa6368c70fbf2…`).
문장 대장: `docs/pit_onehouse/ledger/2024구단60339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2024GuDan60339

namespace I1

/-!
## 쟁점 2024구단60339-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s36] 원문: "이 사건 종전 주택의 양도에 따른 소득이 구 소득세법 제89조 제1항 제3호 (나)목, 구 소득세법 시행령 제154조 제11항, 제155조 제1항에 따라 비과세 양도소득에 해당한다고 봄이 타당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "구 소득세법(2021. 12. 8. 법률 제18578호로 개정되기 전의 것, 이하 같다)" -/
  f1 : w.lawBefore = some 18578
  /-- [s22] 원문: "구 소득세법 시행령(2021. 1. 5. 대통령령 제31380호로 개정되기 전의 것, 이하 같다)" -/
  f2 : w.decreeBefore = some 31380
  /-- [s9] 원문: "서울 양천구 (주소 1 생략) △△△아파트 (동호수 1 생략)(이하 ‘이 사건 종전 주택’이라 한다)" -/
  f3 : w.subject = .house
  /-- [s9] 원문: "1999. 12. 29. 소유권이전등기를 마쳤다" -/
  f4 : w.acquired = some 19991229
  /-- [s18] 원문: "2020. 12. 23. 이 사건 종전 주택 매수인으로부터 매매대금(기존 임대차계약의 보증금 제외)을 완납받고 이 사건 종전 주택 매수인에게 소유권이전등기를 마쳐주었다" -/
  f5 : w.transfer = some 20201223
  /-- [s57] 원문: "이 사건 신규 주택의 잔금을 지급함으로써(2020. 11. 2.) 약 52일 동안 2주택을 보유하게 되었다" -/
  f6 : ∃ c mv tu ba, w.others = [{ how := .bought, acquired := some 20201102, contract := c, movedIn := mv, tenantUntil := tu, bothAdjusted := ba }]
  /-- [s14] 원문: "원고와 원고의 배우자인 소외 3은 2020. 9. 7. 소외 4(이하 ‘이 사건 신규 주택 매도인’이라 한다)로부터" -/
  f7 : ∀ o, o ∈ w.others → o.contract = some 20200907
  /-- [s20] 원문: "원고와 소외 3은 2022. 6. 7. 이 사건 신규 주택으로 이사하고 전입신고를 하였다" -/
  f8 : ∀ o, o ∈ w.others → o.movedIn = some 20220607
  /-- [s21] 원문: "이 사건 신규 주택을 취득할 당시 이 사건 신규 주택과 이 사건 종전 주택은 모두 주택법 제63조의2 제1항 제1호에 따른 조정대상지역에 있었다" -/
  f9 : ∀ o, o ∈ w.others → o.bothAdjusted = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s68] 원문: "‘그 임대차기간이 끝나는 날’을 임대인의 지위를 승계한 원고와 이 사건 신규 주택 임차인간의 약정에 따라 이 사건 신규 주택의 기존 임대차계약에서 정한 임대차기간이 별도의 계약갱신 없이 연장된 2022. 6. 7.로 해석함이 타당하다" -/
  a1 : ∀ o, o ∈ w.others → o.tenantUntil = some 20220607

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OneHouse w := by
  obtain ⟨c, mv, tu, ba, ho⟩ := hf.f6
  have h7 := hf.f7 _ (by rw [ho]; exact List.Mem.head _)
  have h8 := hf.f8 _ (by rw [ho]; exact List.Mem.head _)
  have h9 := hf.f9 _ (by rw [ho]; exact List.Mem.head _)
  have h10 := ha.a1 _ (by rw [ho]; exact List.Mem.head _)
  simp only at h7 h8 h9 h10
  subst h7 h8 h9 h10
  refine ⟨by simp [SubjectOk, hf.f3], Or.inr ⟨{ how := .bought, acquired := some 20201102, contract := some 20200907, movedIn := some 20220607, tenantUntil := some 20220607, bothAdjusted := true }, ⟨by simp [ho], ?_, ?_⟩, Or.inl ⟨by simp, 20201102, 20201223, rfl, hf.f5, ⟨19991229, Or.inl hf.f4, by decide⟩, ?_, ?_⟩⟩, 20201223, Or.inl ⟨hf.f5, Or.inl (by simp [hf.f3])⟩, ?_⟩
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f5]
  · intro o' ho' _
    simpa [ho] using ho'
  · intro o' ho'
    exact Or.inl (by simpa [ho] using ho')
  · simp [TempWindow, Gap, HoldBy, On, Off, MovedBy, BeforeCut, AfterCut, plusYears, plusMonths, hf.f2, hf.f4, hf.f5]
    exact Or.inl ⟨19991229, Or.inl rfl, by decide⟩
  · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨by simp [On, hf.f2, hf.f5], ⟨19991229, Or.inl hf.f4, by decide⟩, ?_, ?_⟩)))
    · exact Or.inr (Or.inr (Or.inl ⟨19991229, hf.f4, by decide⟩))
    · exact Or.inl (by simp [Off, hf.f2, hf.f5])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 18578
    decreeBefore := some 31380
    transfer := some 20201223
    acquired := some 19991229
    others := [{ how := .bought, acquired := some 20201102, contract := some 20200907, movedIn := some 20220607, tenantUntil := some 20220607, bothAdjusted := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2024GuDan60339
