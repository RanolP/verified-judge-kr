import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2017-09-07 선고 2016두35083 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-07_2016두35083.md` (sha256 `13f91bea489b37ee…`).
문장 대장: `docs/pit_onehouse/ledger/2016두35083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2016Du35083

namespace I1

/-!
## 쟁점 2016두35083-1 — 옛 검증용(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s11] 원문: "원고는 이 사건 아파트의 양도 당시 이미 이혼한 소외인과는 분리되어 따로 1세대를 구성하므로 이 사건 아파트는 비과세 대상인 1세대 1주택에 해당한다"

**미증명** (no_facts): 양도일 현재 원고 세대(원고 본인과 생계를 같이하는 가족)에 다른 주택이 없다는 것을 말하는 인정사실 구절이 없다. 판결문에 나오는 다른 주택은 소외인의 아파트 8채뿐인데 그것도 피고의 처분 이유로만 소개되어 있고(s10), 원고 자신의 다른 주택 유무를 말하는 구절은 없다. 법원의 판단(이혼한 종전 배우자는 법률상 배우자가 아니어서 따로 1세대)에서 나오는 것은 '법률상 배우자 소유로 세대 주택 수에 들어가는 자산은 없다'는 데까지이고, 양도일 현재 1주택(Single w) 전체는 나오지 않는다. 그 부분과 보유 3년만 부분 증명했다. 서울 등 지역 거주요건(소재지·거주기간)에 관한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제89조 제1항 제3호" -/
  f1 : w.lawBefore = some 9897
  /-- [m1] 원문: "구 소득세법 시행령(2010. 2. 18. 대통령령 제22034호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 22034
  /-- [s10] 원문: "원고는 2003. 5. 21. 이 사건 아파트를 취득하였다가 2008. 9. 8. 서울특별시에 협의취득을 원인으로 양도한 사실" -/
  f3 : w.subject = .house
  /-- [s10] 원문: "원고는 2003. 5. 21. 이 사건 아파트를 취득하였다가" -/
  f4 : w.acquired = some 20030521
  /-- [s10] 원문: "2008. 9. 8. 서울특별시에 협의취득을 원인으로 양도한 사실" -/
  f5 : w.transfer = some 20080908
  /-- [s10] 원문: "이 사건 아파트를 취득하였다가" -/
  f6 : w.apartment = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "그 이혼을 무효로 볼 수 없고, 따라서 원고는 이 사건 아파트의 양도 당시 이미 이혼한 소외인과는 분리되어 따로 1세대를 구성하므로" -/
  a1 : ∀ o, o ∈ w.others → o.owner ≠ .spouse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∀ o, o ∈ w.others → Counts w o → o.owner = .self ∨ o.owner = .family) ∧ HoldBy w 20080908 3 := by
  refine ⟨?_, 20030521, Or.inl hf.f4, by decide⟩
  intro o ho hc
  rcases hc.1 with h | h | h
  · exact Or.inl h
  · exact absurd h (ha.a1 o ho)
  · exact Or.inr h.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9897
    decreeBefore := some 22034
    acquired := some 20030521
    transfer := some 20080908
    apartment := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2016Du35083
