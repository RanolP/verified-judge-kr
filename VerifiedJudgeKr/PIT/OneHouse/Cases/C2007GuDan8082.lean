import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2008-01-17 선고 2007구단8082 (양도소득세등부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2008-01-17_2007구단8082.md` (sha256 `bb130c5dc5ba3576…`).
문장 대장: `docs/pit_onehouse/ledger/2007구단8082.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007GuDan8082

namespace I1

/-!
## 쟁점 2007구단8082-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s51] 원문: "제154조 제1항이 정한 1세대 1주택의 양도로서 비과세 대상에 해당한다 할 것임에도 그와 달리 보아 한 이 사건 처분은 위법하다"

**미증명** (rule_conflict): 법원은 재건축대상아파트가 사업계획승인으로 '부동산을 취득할 수 있는 권리'로 바뀌었다가 2004. 8. 23. 준공으로 비로소 다른 주택이 되었다고 보아 일시적 2주택 특례(시행령 제155조 제1항)를 적용했고, 98두13508의 법리는 이 사건에 그대로 적용되지 않는다고 했다(s37~s41). 규칙의 TempOk는 [법리](2007두8973, 98두13508)에 따라 세대가 이미 가진 주택을 재건축조합에 제공하고 받은 신축 주택(how = .rebuiltOwn)을 '다른 주택의 취득'으로 보지 않는다. 인정사실에 규칙을 적용하면 양도일 현재 다른 주택(재건축아파트)이 하나 있고 어느 특례도 적용되지 않아 ¬ Single w, 곧 법원과 반대 결론이 나온다(작업 중 Lean으로 확인했다: not_single_of_only와 how = .rebuiltOwn). 양도 자산과 보유·거주기간 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m4] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 19254
  /-- [s13] 원문: "(이하 ‘이 사건 쟁점아파트’라 한다)를 취득하여" -/
  f3 : w.subject = .house
  /-- [s37] 원문: "원고가 2001. 4. 23. 이 사건 쟁점아파트를 취득함으로써" -/
  f4 : w.acquired = some 20010423
  /-- [s37] 원문: "2005. 5. 2. 이 사건 쟁점아파트를 양도하였으므로" -/
  f5 : w.transfer = some 20050502
  /-- [s13] 원문: "취득하여 이를 3년 이상 보유·거주하다가" -/
  f6 : ∃ r, w.resMonths = some r ∧ 36 ≤ r
  /-- [s12] 원문: "서울 성동구 금호동2가 1208 외 6필지 두산아파트" -/
  f7 : w.inResArea = true
  /-- [s12] 원문: "서울 성동구 금호동2가 1208 외 6필지 두산아파트" -/
  f8 : w.apartment = true
  /-- [s17] 원문: "양도가액은 309,500,000원이었으나" -/
  f9 : w.price = some 309500000
  /-- [s14] 원문: "위 양도 당시 이 사건 재건축아파트 외에 또 다른 주택은 보유하고 있지 않았다" -/
  f10 : ∃ o, w.others = [o]
  /-- [s11] 원문: "원고는 주택재건축사업의 조합원으로서 당산푸르지오아파트 제102동 1501호(이하 ‘이 사건 재건축아파트’라 한다)의 입주자로 선정되어 이 사건 재건축아파트에 관하여 2004. 10. 21. 원고 명의로 소유권보존등기가 경료되었다" -/
  f11 : ∀ o, o ∈ w.others → o.kind = .house ∧ o.owner = .self ∧ o.how = .rebuiltOwn ∧ o.disposed = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "이 사건 재건축아파트가 2004. 8. 23. 완성됨으로써 비로소 2주택 보유자가 되었다 할 것인데" -/
  a1 : ∀ o, o ∈ w.others → o.acquired = some 20040823

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SubjectOk w ∧ PeriodOk w := by
  obtain ⟨r, hr, hr36⟩ := hf.f6
  refine ⟨by simp [SubjectOk, hf.f3], 20050502, Or.inl ⟨hf.f5, Or.inl (by simp [hf.f3])⟩, ?_⟩
  refine Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [On, hf.f2, hf.f5], by simp [Off, hf.f2, hf.f5], ?_, Or.inl ⟨20010423, Or.inl hf.f4, by decide⟩⟩)))
  refine Or.inr (Or.inr (Or.inr (Or.inr ⟨by simp [On, hf.f2, hf.f5], by simp [Off, hf.f2, hf.f5], Or.inl (Or.inl ⟨r, hr, by omega⟩)⟩)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 19254
    acquired := some 20010423
    transfer := some 20050502
    resMonths := some 36
    inResArea := true
    apartment := true
    price := some 309500000
    others := [{ how := .rebuiltOwn, acquired := some 20040823 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨36, rfl, by decide⟩, rfl, rfl, rfl, ⟨_, rfl⟩, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2007GuDan8082
