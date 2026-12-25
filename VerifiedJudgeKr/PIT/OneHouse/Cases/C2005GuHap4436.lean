import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대구지방법원 2007-05-23 선고 2005구합4436 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/대구지방법원_2007-05-23_2005구합4436.md` (sha256 `12fe248aceb0223b…`).
문장 대장: `docs/pit_onehouse/ledger/2005구합4436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2005GuHap4436

namespace I1

/-!
## 쟁점 2005구합4436-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s73] 원문: "‘1세대 1주택’에 의한 양도소득세의 비과세대상으로 의제됨에도 불구하고, 원고에게 재건축개나리아파트분양권의 양도에 관한 양도소득세를 부과한 피고의 이 사건 처분은 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m5] 원문: "구 소득세법 시행령(2003. 12. 30. 대통령령 제18173호로 개정되기 전의 것) 제155조 제16항" -/
  f2 : w.decreeBefore = some 18173
  /-- [s10] 원문: "원고는 1990. 12. 15. 서울 강남구 역삼동 755-1 개나리3차아파트" -/
  f3 : w.acquired = some 19901215
  /-- [s14] 원문: "원고는 재건축사업대상아파트인 기존개나리아파트의 소유자로서 기존개나리아파트에 관한 재건축아파트의 분양권(이하 ‘재건축개나리아파트분양권’이라 한다)을 취득하게 되었다" -/
  f4 : w.subject = .memberRight
  /-- [s13] 원문: "개나리아파트재건축조합은 2003. 3. 11. 강남구청장으로부터" -/
  f5 : w.approval = some 20030311
  /-- [s17] 원문: "원고는 2003. 7. 29." -/
  f6 : w.transfer = some 20030729
  /-- [s16] 원문: "원고는 2003. 7. 1. 대덕맨션을 양도하고" -/
  f7 : ∃ a, w.others = [{ acquired := a, disposed := some 20030701 }]
  /-- [s18] 원문: "소외인에게 재건축개나리아파트분양권을 금 600,000,000원에 양도하였는데" -/
  f8 : w.price = some 600000000

theorem holding (w : World) (hf : Findings w) : OneHouse w := by
  obtain ⟨a, ho⟩ := hf.f7
  refine ⟨by simp [SubjectOk, hf.f4], Or.inl ?_, 20030311, ?_, ?_⟩
  · intro o ho' hc
    simp [ho] at ho'
    subst ho'
    simp [Counts, Holding.heldAt, hf.f6] at hc
  · exact Or.inr (Or.inl ⟨hf.f4, by simp [On, hf.f2, hf.f6], hf.f5⟩)
  · simp [PeriodBy, On, Off, ResArea, HoldBy, plusYears, hf.f2, hf.f3, hf.f6]
    exact Or.inl ⟨_, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 18173
    acquired := some 19901215
    subject := .memberRight
    approval := some 20030311
    transfer := some 20030729
    others := [{ acquired := some 19911216, disposed := some 20030701 }]
    price := some 600000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ⟨some 19911216, ?_⟩, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2005GuHap4436
