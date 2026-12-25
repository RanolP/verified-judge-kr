import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1994-10-11 선고 94누4820 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-11_94누4820.md` (sha256 `7257829fb1e41c45…`).
문장 대장: `docs/pit_onehouse/ledger/94누4820.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C94Nu4820

namespace I1

/-!
## 쟁점 94누4820-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s12] 원문: "아파트 이전등기일이 소득세법상 원고가 소유권을 취득한 일자라고 주장하면서 원심판결을 비난하는 상고논지는 받아들일 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이전등기할 때 비로소 취득한 것이라고 한다면 이 사건 주택의 소유권이전등기 일자인 1990.5.10.과는 1년 이내임으로" -/
  a1 : w.transfer = some 19900510
  /-- [s11] 원문: "원고가 위 아파트에 입주한 1989.1.28.이라고 주장하였고(피고측 1994.1.5.자 준비서면 참조), 이에 대하여 원고는 명백히 다투지 아니하여 자백한 것으로 보아야 할 뿐 아니라 아파트의 경우 특단의 사정이 없는 한 분양받은 사람이 입주하기 위하여는 분양대금을 전부 납입한 후 입주하는 것이 원칙이고, 따라서 소득세법상의 취득시기를 입주일자로 보아야 하는 것이 온당하고" -/
  a2 : w.others = [{ acquired := some 19890128, movedIn := some 19890128 }]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { acquired := some 19890128, movedIn := some 19890128 }
  · refine ⟨by simp [ha.a2], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, ha.a1]
    · intro o' ho' _
      simpa [ha.a2] using ho'
  · simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, plusYears, plusMonths, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19900510
    others := [{ acquired := some 19890128, movedIn := some 19890128 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C94Nu4820
