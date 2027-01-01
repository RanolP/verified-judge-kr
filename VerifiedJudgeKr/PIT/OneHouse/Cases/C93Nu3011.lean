import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-06-11 선고 93누3011 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-11_93누3011.md` (sha256 `95c7eac38c545221…`).
문장 대장: `docs/pit_onehouse/ledger/93누3011.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu3011

namespace I1

/-!
## 쟁점 93누3011-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s9] 원문: "원고가 이 사건 아파트를 보유한 기간이 5년 이상임은 역수상 분명하므로 그 양도 당시 위 아파트가 원고가 구성하는 세대에서 국내에 소유하고 있는 유일한 주택이었다면 위 아파트의 양도로 인하여 발생하는 소득은 소득세법시행령 제15조 제1항 제2호 소정의 비과세요건을 갖추고 있는 것이라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: hold5_only_house
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "원고가 이 사건 아파트를 1983.12.12. 취득하였다가 1990.8.30. 양도한" -/
  f3 : w.transfer = some 19900830
  /-- [s7] 원문: "원고가 이 사건 아파트를 1983.12.12. 취득하였다가" -/
  f4 : w.acquired = some 19831212
  /-- [s7] 원문: "원고가 이 사건 아파트를 1983.12.12. 취득하였다가" -/
  f5 : w.apartment = true
  /-- [s7] 원문: "원고가 1985.4.30. 소외인과 혼인하여 1세대를 구성하였는바 위 소외인이 1986.4.30. 공무원연금관리공단의 주택조합으로부터 서울 영등포구 (주소 생략) 현대아파트 1층 105호를 취득하였다가 1990.4.27. 양도한 사실" -/
  f6 : { owner := .spouse, acquired := some 19860430, disposed := some 19900427 } ∈ w.others
  /-- [s7] 원문: "원고가 1985.4.30. 소외인과 혼인하여 1세대를 구성하였는바" -/
  f7 : w.marriage = some 19850430
  /-- [s7] 원문: "원고가 이 사건 아파트를 1983.12.12. 취득하였다가 1990.8.30. 양도한" -/
  f8 : w.subject = .house

theorem holding (w : World) (hf : Findings w) : Alone w → OneHouse w := by
  intro h1
  refine ⟨by simp [SubjectOk, hf.f8], single_of_alone w h1, 19900830, Or.inl ⟨hf.f3, Or.inr (by simp [Off, hf.f2, hf.f3])⟩, ?_⟩
  right; right; left
  exact ⟨by simp [On, hf.f2, hf.f3], by simp [Off, hf.f2, hf.f3], Or.inr (Or.inl ⟨19831212, Or.inl hf.f4, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19900830
    acquired := some 19831212
    apartment := true
    others := [{ owner := .spouse, acquired := some 19860430, disposed := some 19900427 }]
    marriage := some 19850430 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu3011
