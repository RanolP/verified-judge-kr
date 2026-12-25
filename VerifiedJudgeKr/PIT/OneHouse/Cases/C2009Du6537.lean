import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2011-09-08 선고 2009두6537 (양도소득세경정신청에대한거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-08_2009두6537.md` (sha256 `4c911f281147c7ed…`).
문장 대장: `docs/pit_onehouse/ledger/2009두6537.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2009Du6537

namespace I1

/-!
## 쟁점 2009두6537-1 — 보정용

법원의 결론: 1세대1주택으로 비과세한다
[s16] 원문: "이 사건 아파트의 양도는 1세대 1주택 비과세대상에 해당한다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제94조 제1항 제2호 (가)목, 제89조 제1항 제3호" -/
  f1 : w.lawBefore = some 9897
  /-- [m1] 원문: "구 소득세법 시행령(2007. 2. 28. 대통령령 제19890호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 19890
  /-- [s14] 원문: "2006. 9. 18. 이를 양도한 후" -/
  f3 : w.transfer = some 20060918
  /-- [s14] 원문: "원고는 1997. 12. 6. 서울 양천구 신정동 (이하 3 생략)(이하 ‘이 사건 아파트’라고 한다)을 취득하여" -/
  f4 : w.acquired = some 19971206
  /-- [s14] 원문: "(이하 ‘이 사건 아파트’라고 한다)을 취득하여 그곳에서 세대 전원이 2년 이상 거주하다가 2006. 9. 18. 이를 양도한 후" -/
  f5 : w.subject = .house
  /-- [s14] 원문: "그곳에서 세대 전원이 2년 이상 거주하다가" -/
  f6 : ∃ r, w.resMonths = some r ∧ 24 ≤ r
  /-- [s12] 원문: "2005. 11. 29. 사망하였고, 소외인으로부터 위 입주자로 선정된 지위를 상속한 원고" -/
  f7 : ∃ k ap, w.others = [{ kind := k, how := .inherited, acquired := some 20051129, approval := ap }]
  /-- [s11] 원문: "2003. 6. 30. 재건축사업계획승인을 받았으며, 그 무렵 소외인은 장차 건설될 서울 양천구 신월동 (이하 2 생략)(이하 ‘이 사건 재건축아파트’라고 한다)의 입주자로 선정되어" -/
  f8 : ∀ o, o ∈ w.others → o.approval = some 20030630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "그 이전에는 단지 이 사건 재건축아파트를 분양받을 권리, 즉 부동산을 취득할 수 있는 권리를 보유하고 있었을 뿐이므로" -/
  a1 : ∀ o, o ∈ w.others → o.kind = .memberRight

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OneHouse w := by
  obtain ⟨k, ap, hl⟩ := hf.f7
  have hk := ha.a1 { kind := k, how := .inherited, acquired := some 20051129, approval := ap } (by simp [hl])
  simp at hk
  subst hk
  have hap := hf.f8 { kind := .memberRight, how := .inherited, acquired := some 20051129, approval := ap } (by simp [hl])
  simp at hap
  subst hap
  refine ⟨by simp [SubjectOk, hf.f5], Or.inl ?_, 20060918, ?_, ?_⟩
  · intro o ho ⟨_, hi, _⟩
    simp [hl] at ho
    subst ho
    simp [IsHouse] at hi
  · exact Or.inl ⟨hf.f3, Or.inl (by simp [hf.f5])⟩
  · obtain ⟨r, hr, hr24⟩ := hf.f6
    simp [PeriodBy, ResArea, On, Off, HoldBy, Res, plusYears, hf.f2, hf.f3, hf.f4, hr]
    exact ⟨Or.inr (Or.inl (Or.inl hr24)), 19971206, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9897
    decreeBefore := some 19890
    transfer := some 20060918
    acquired := some 19971206
    resMonths := some 24
    others := [{ kind := .memberRight, how := .inherited, acquired := some 20051129, approval := some 20030630 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2009Du6537
