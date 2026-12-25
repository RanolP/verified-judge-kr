import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1996-10-25 선고 96누9935 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-10-25_96누9935.md` (sha256 `8cca90f82096c2dc…`).
문장 대장: `docs/pit_onehouse/ledger/96누9935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C96Nu9935

namespace I1

/-!
## 쟁점 96누9935-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "위 시행규칙 제6조 제1항 소정의 기간 내에 이 사건 제2주택으로 주거를 이전하지 아니한 원고는 종전 주택인 이 사건 주택의 양도로 인한 소득에 대하여 비과세를 받을 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: temp_move_in
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s11] 원문: "원고가 이 사건 제2주택으로 주거를 이전하지 않아" -/
  f3 : ∀ o, o ∈ w.others → o.movedIn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 주택의 양도시기는 위 같은 해 10. 13.이라고 할 것이므로" -/
  a1 : w.transfer = some 19931013
  /-- [s8] 원문: "이 사건 제2주택의 취득시기는 위 1993. 9. 16.이고, 이 사건 주택의 양도시기는 위 같은 해 10. 13.이라고 할 것이므로, 원고가 이 사건 주택을 양도할 당시 원고는 일시적으로 1세대 2주택 보유자이었다" -/
  a2 : w.others = [{ acquired := some 19930916 }]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w ∧ ¬ OneHouseExcused w := by
  have hs : ¬ Single w := by
    apply not_single_of_only w { acquired := some 19930916 }
    · refine ⟨by simp [ha.a2], ?_, ?_⟩
      · simp [Counts, InHousehold, IsHouse, Holding.heldAt, ha.a1]
      · intro o' ho' _
        simpa [ha.a2] using ho'
    · simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, plusYears, plusMonths, hf.f2, ha.a1]
  exact ⟨fun h => hs h.2.1, fun h => hs h.2.1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19931013
    others := [{ acquired := some 19930916 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C96Nu9935
