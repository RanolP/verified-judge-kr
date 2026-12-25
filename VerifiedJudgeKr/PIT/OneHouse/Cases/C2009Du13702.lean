import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2009-12-24 선고 2009두13702 (양도소득세경정처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-24_2009두13702.md` (sha256 `7ab650ecb258401a…`).
원심: 서울고등법원 2009-07-14 선고 2008누36373, precedent-kr `세무/하급심/서울고등법원_2009-07-14_2008누36373.md` (sha256 `39a1f9b64a4a38a6…`).
제1심: 서울행정법원 2008-11-10 선고 2008구단7062, precedent-kr `세무/하급심/서울행정법원_2008-11-10_2008구단7062.md` (sha256 `7bf7f571294dad97…`).
문장 대장: `docs/pit_onehouse/ledger/2009두13702.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2009Du13702

namespace I1

/-!
## 쟁점 2009두13702-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 제1심에서 양도일(2006. 12. 11.), 배우자의 조합원입주권과 인가일(2006. 1. 25.)을 가져와 그 입주권이 주택 수에 들어간다는 것(¬ Alone w)까지 부분 증명했다. 결론(¬ OneHouse w)은 끌어낼 수 없다. 원심이 말한 대로 입주권 취득일을 2006. 1. 25.로 두면 일시적 2주택 규칙(TempOk)의 1년 기간 안이 되어 Single w가 성립한다. 이 입주권은 2002년부터 배우자가 가진 주택이 바뀐 것이어서 '다른 주택의 취득'이 아닌데, 규칙의 제외(rebuiltOwn)는 재건축으로 받은 신축 주택만 말하고 입주권은 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [제1심 서울행정법원 2008-11-10 선고 2008구단7062 · b15] 원문: "원고는 2006. 12. 11. 이 사건 아파트를 매매대금 5억 9,100만원에 양도한 후"
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실(b21). 원심이 제1심을 인용(a10-a12)했고 상고 기각(s11) -/
  f3 : w.transfer = some 20061211
  /-- [s9] 원문: "이 사건 아파트를 양도한 것이어서" -/
  f4 : w.subject = .house
  /-- [제1심 서울행정법원 2008-11-10 선고 2008구단7062 · b45] 원문: "소외인이 아파트를 보유하고 있던 중 2006. 1. 25. 관리처분계획이 인가됨으로 인해 이 사건 분양권을 취득하였다"
  상급심이 수긍함: [s10] "원심의 위와 같은 판단은 정당하고" -/
  f5 : ∃ o, o ∈ w.others ∧ o.kind = .memberRight ∧ o.owner = .spouse ∧ o.approval = some 20060125 ∧ o.acquired = some 20060125 ∧ o.disposed = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Alone w := by
  intro h
  obtain ⟨o, ho, hk, how, hap, hacq, hdis⟩ := hf.f5
  refine h o ho ⟨Or.inr (Or.inl how), by simp [IsHouse, LawOn, hk, hf.f1, hf.f3, hap], fun t ht => ?_⟩
  rw [hf.f3] at ht
  cases ht
  simp [Holding.heldAt, hacq, hdis]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20061211
    others := [{ kind := .memberRight, owner := .spouse, approval := some 20060125, acquired := some 20060125 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2009Du13702
