import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-12-26 선고 97누16404 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-26_97누16404.md` (sha256 `086cb3f7333cb96f…`).
문장 대장: `docs/pit_onehouse/ledger/97누16404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu16404

namespace I1

/-!
## 쟁점 97누16404-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "이에 기초한 원심의 위 판단 역시 앞서 본 당원의 견해에 부합하는 것으로서 정당하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s9] 원문: "원고가 원심판시 제1부동산을 1987. 12. 17. 취득하였다가" -/
  f3 : w.acquired = some 19871217

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "등기부상 원고가 위 제2부동산을 취득한 시기는 1991. 6. 29.이고 위 제1부동산을 양도한 시기는 1992. 10. 22.로서" -/
  a1 : w.transfer = some 19921022
  /-- [s9] 원문: "소외 2로부터 원심판시 제2부동산을 매수하면서 이에 대하여 1991. 6. 29. 원고 앞으로 소유권이전등기를 경료한 사실을 인정한 다음, 위 구 소득세법시행령 제53조 제1항 제2호가 원고의 주장처럼 대금을 청산하기 전에 소유권이전등기를 한 경우에는 등기부에 기재된 등기접수일을 자산의 취득시기 및 양도시기로 간주하도록 규정하고 있으며, 등기부상 원고가 위 제2부동산을 취득한 시기는 1991. 6. 29.이고" -/
  a2 : w.others = [{ how := .bought, acquired := some 19910629 }]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .bought, acquired := some 19910629 }
  · refine ⟨by simp [ha.a2], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, ha.a1]
    · intro o' ho' _
      simpa [ha.a2] using ho'
  · simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, plusYears, plusMonths, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquired := some 19871217
    transfer := some 19921022
    others := [{ how := .bought, acquired := some 19910629 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu16404
