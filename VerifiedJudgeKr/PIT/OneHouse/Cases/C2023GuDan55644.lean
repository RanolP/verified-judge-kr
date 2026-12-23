import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2024-02-14 선고 2023구단55644 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2024-02-14_2023구단55644.md` (sha256 `0878905fe6c62354…`).
문장 대장: `docs/pit_onehouse/ledger/2023구단55644.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2023GuDan55644

namespace I1

/-!
## 쟁점 2023구단55644-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s61] 원문: "앞서 살핀 것과 같이 원고들의 주장은 모두 이유 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2020. 8. 18. 법률 제17477호로 개정되기 전의 것) 제89조 제1항 제3호 (가)목" -/
  f1 : w.lawBefore = some 17477
  /-- [s11] 원문: "구 소득세법 시행령(2020. 2. 11. 대통령령 제30395호로 개정되어 2021. 2. 17. 대통령령 제31442호로 개정되기 전의 것, 이하 같다)" -/
  f2 : w.decreeBefore = some 31442
  /-- [s11] 원문: "원고들은 2020. 7. 30. 종전주택의 각 1/2지분을 각 매매대금 7억 2,500만 원에 양도" -/
  f3 : w.transfer = some 20200730
  /-- [s10] 원문: "서울 동작구 (주소 1 생략) 아파트 (동호수 1 생략)(이하 ‘종전주택’이라 한다)" -/
  f4 : w.subject = .house
  /-- [s10] 원문: "원고들은 2017. 1. 18. 서울 동작구 (주소 1 생략) 아파트 (동호수 1 생략)(이하 ‘종전주택’이라 한다)의 1/2지분씩을 각 매매대금 4억 원에 취득하여" -/
  f5 : w.acquired = some 20170118
  /-- [s10] 원문: "2020. 6. 23. 서울 서초구 (주소 2 생략) 아파트 (동호수 2 생략)(이하 ‘신규주택’이라 한다)의 1/2지분씩을 각각 취득하였다" -/
  f6 : ∃ mv tu ba, w.others = [{ acquired := some 20200623, movedIn := mv, tenantUntil := tu, bothAdjusted := ba }]
  /-- [s64] 원문: "신규주택의 전 소유자와 임차인 사이의 임대차계약기간이 2019. 7. 30.부터 2021. 7. 29.까지였으므로" -/
  f7 : ∀ o, o ∈ w.others → o.tenantUntil = some 20210729
  /-- [s69] 원문: "원고들이 임차인과 구 소유자 사이의 임대차계약기간 종료일까지 신규주택으로의 이사 및 전입신고 의무를 이행하지 못하게 된 시점" -/
  f8 : ∀ o, o ∈ w.others → ∀ m, o.movedIn = some m → 20210729 < m

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s64] 원문: "이 사건 시행령 조항에 따라 위 임대차계약 종료일인 2021. 7. 29.까지로 전입신고 및 이사 기한이 연장되었다고 보아야 한다" -/
  a1 : ∀ o, o ∈ w.others → o.bothAdjusted = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  obtain ⟨mv, tu, ba, ho⟩ := hf.f6
  have h7 := hf.f7 _ (by rw [ho]; exact List.Mem.head _)
  have h8 := hf.f8 _ (by rw [ho]; exact List.Mem.head _)
  have h9 := ha.a1 _ (by rw [ho]; exact List.Mem.head _)
  simp only at h7 h8 h9
  subst h7 h9
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { acquired := some 20200623, movedIn := mv, tenantUntil := some 20210729, bothAdjusted := true }
  · refine ⟨by simp [ho], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
    · intro o' ho' _
      simpa [ho] using ho'
  · cases mv with
    | none =>
      simp [TempOk, TempWindow, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, BeforeCut, AfterCut, plusYears, plusMonths, hf.f2, hf.f3]
    | some m =>
      have hm : 20210729 < (m : Nat) := h8 m rfl
      simp [TempOk, TempWindow, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, BeforeCut, AfterCut, plusYears, plusMonths, hf.f2, hf.f3]
      intro _ _ _
      exact ⟨Nat.lt_trans (by decide) hm, hm⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 17477
    decreeBefore := some 31442
    transfer := some 20200730
    acquired := some 20170118
    others := [{ acquired := some 20200623, tenantUntil := some 20210729, bothAdjusted := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2023GuDan55644
