import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-07-28 선고 92누5713 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-28_92누5713.md` (sha256 `4b114cfb2376935b…`).
문장 대장: `docs/pit_onehouse/ledger/92누5713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu5713

namespace I1

/-!
## 쟁점 92누5713-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s9] 원문: "신·구주택의 거주기간을 통산하면 3년 이상이 됨이 역수상 명백하여 이 부분은 1세대 1주택의 요건에 해당하므로 그 부분의 양도에 대한 양도소득세등은 비과세하여야"

이 판결이 스스로 세운 법리로 증명함: rebuild_aggregate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제15조" -/
  f2 : w.decreeBefore = some 13194
  /-- [s7] 원문: "1989.9.30. 이 사건 대지 2필지를 포함한 이 사건 주택을 양도한 사실" -/
  f3 : w.transfer = some 19890930
  /-- [s7] 원문: "1989.9.30. 이 사건 대지 2필지를 포함한 이 사건 주택을 양도한 사실" -/
  f4 : w.subject = .house
  /-- [s7] 원문: "노후된 위 주택전부를 헐고 1987.12.24. 그 자리에 이 사건 주택을 신축하여" -/
  f5 : w.rebuilt = true
  /-- [s7] 원문: "원고가 1972.3.6. 서울 종로구 (주소 1 생략) 대 162평방미터 및 그 지상의 단독주택 1동을 취득하여 거주하다가" -/
  f6 : w.priorAcquired = some 19720306
  /-- [s7] 원문: "1987.12.24. 그 자리에 이 사건 주택을 신축하여" -/
  f7 : w.acquired = some 19871224
  /-- [s9] 원문: "신·구주택의 거주기간을 통산하면 3년 이상이 됨이 역수상 명백하여" -/
  f9 : ∃ r p, w.resMonths = some r ∧ w.priorResMonths = some p ∧ 36 ≤ r + p

theorem holding (w : World) (hf : Findings w) : Alone w → OneHouse w := by
  intro h1
  obtain ⟨r, p, hr, hp, hsum⟩ := hf.f9
  refine ⟨by simp [SubjectOk, hf.f4], single_of_alone w h1, 19890930, Or.inl ⟨hf.f3, Or.inl (by simp [hf.f4])⟩, ?_⟩
  refine Or.inr (Or.inr (Or.inl ⟨by simp [On, hf.f2, hf.f3], by simp [Off, hf.f2, hf.f3], Or.inl ⟨?_, 19720306, Or.inr ⟨hf.f5, hf.f6⟩, by decide⟩⟩))
  exact Or.inr ⟨hf.f5, p, hp, Or.inr ⟨r, hr, hsum⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 13194
    transfer := some 19890930
    rebuilt := true
    priorAcquired := some 19720306
    acquired := some 19871224
    resMonths := some 21
    priorResMonths := some 36 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ⟨21, 36, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누5713-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "이 사건 주택 중 (주소 1 생략) 대지와 그 지상의 위 건물은"

**미증명** (court_undetermined): 대법원은 (주소 1) 대지와 그 지상 건물 부분만 1세대1주택 요건에 해당한다고 하고, 1987. 4. 2. 취득한 (주소 2) 대지 18.8㎡에 관하여는 결론을 내지 않은 채 파기환송했다. 이 토지가 부수토지인지(appurtenant), 그 보유·거주기간을 어떻게 볼지에 관한 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제15조" -/
  f2 : w.decreeBefore = some 13194
  /-- [s7] 원문: "1989.9.30. 이 사건 대지 2필지를 포함한 이 사건 주택을 양도한 사실" -/
  f3 : w.transfer = some 19890930
  /-- [s7] 원문: "1987.4.2. (주소 2 생략) 대 18.8평방미터를 취득하여 위 부지로 사용하던 중" -/
  f4 : w.subject = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 13194
    transfer := some 19890930
    subject := .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C92Nu5713
