import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2005-03-11 선고 2004두9456 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-03-11_2004두9456.md` (sha256 `00b7579d3c767b11…`).
문장 대장: `docs/pit_onehouse/ledger/2004두9456.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2004Du9456

namespace I1

/-!
## 쟁점 2004두9456-1 — 보정용

법원의 결론: 1세대1주택으로 비과세한다
[s9] 원문: "이 사건 분양권의 양도로 인하여 발생한 소득은 양도소득세 비과세대상에 해당한다고 판단하였는바, 앞서 본 법리와 관계 법령의 규정 및 기록에 비추어 살펴보면, 위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: member_right_temp
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 6781
  /-- [m1] 원문: "구 소득세법시행령(2001. 12. 31. 대통령령 제17456호로 개정되기 전의 것) 제154조 제1항, 제155조 제1항, 제16항" -/
  f2 : w.decreeBefore = some 17456
  /-- [s9] 원문: "원고가 1994. 5. 3.경 이 사건 기존주택을 취득하여" -/
  f3 : w.acquired = some 19940503
  /-- [s9] 원문: "1999. 7. 29.경 승인된 사업계획에 따라 취득한 이 사건 분양권을 2001. 1. 30.경 타에 양도한 사실" -/
  f4 : w.subject = .memberRight
  /-- [s9] 원문: "1999. 7. 29.경 승인된 사업계획" -/
  f5 : w.approval = some 19990729
  /-- [s9] 원문: "이 사건 분양권을 2001. 1. 30.경 타에 양도한 사실" -/
  f6 : w.transfer = some 20010130
  /-- [s9] 원문: "재건축사업이 시행되자 1999. 4. 26.경 이 사건 신주택을 취득하여 이주하였는데" -/
  f7 : ∃ m, w.others = [{ acquired := some 19990426, movedIn := some m }]

theorem holding (w : World) (hf : Findings w) : OneHouse w := by
  obtain ⟨m, ho⟩ := hf.f7
  refine ⟨by simp [SubjectOk, hf.f4], ?_, 19990729, ?_, ?_⟩
  · refine Or.inr ⟨{ acquired := some 19990426, movedIn := some m }, ⟨by simp [ho], ?_, ?_⟩, Or.inl ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f6]
    · intro o' ho' _
      simpa [ho] using ho'
    · refine ⟨by simp, 19990426, 20010130, rfl, hf.f6, ⟨19940503, Or.inl hf.f3, by decide⟩, ?_, ?_⟩
      · intro o' ho'
        left
        simpa [ho] using ho'
      · simp [TempWindow, On, Off, plusYears, hf.f2, hf.f6]
  · exact Or.inr (Or.inl ⟨hf.f4, by simp [On, hf.f2, hf.f6], hf.f5⟩)
  · simp [PeriodBy, On, Off, ResArea, HoldBy, plusYears, hf.f2, hf.f3, hf.f6]
    exact Or.inl ⟨_, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 17456
    acquired := some 19940503
    subject := .memberRight
    approval := some 19990729
    transfer := some 20010130
    others := [{ acquired := some 19990426, movedIn := some 19990426 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ⟨19990426, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2004Du9456
