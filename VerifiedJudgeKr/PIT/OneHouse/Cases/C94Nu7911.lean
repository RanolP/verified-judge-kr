import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1995-03-10 선고 94누7911 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-03-10_94누7911.md` (sha256 `541cb39a9ce15e86…`).
문장 대장: `docs/pit_onehouse/ledger/94누7911.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C94Nu7911

namespace I1

/-!
## 쟁점 94누7911-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "이 사건 종전주택의 양도가 1세대 1주택의 비과세요건이 모두 충족되는 것이라고 볼 수 없다하여 이 사건 부과처분은 적법하다고 판단하였는바, 위와 같은 원심의 판단은 앞서 본 취지에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: temp_move_in
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1994.12.22. 법률 제4803호로 전문 개정되기 전) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "1991. 5. 24. 종전주택을 양도하고" -/
  f3 : w.transfer = some 19910524
  /-- [s9] 원문: "1990. 12. 19. 같은 구 (주소 2 생략)○○○동△△△호 43평형 주택을 새로 취득한 후 1991. 5. 24. 종전주택을 양도하고, 타인소유의 주택을 임차하여 거주하다가 1993. 1. 12.에 이르러 신주택으로 주거를 이전한 사실" -/
  f4 : w.others = [{ acquired := some 19901219, movedIn := some 19930112 }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { acquired := some 19901219, movedIn := some 19930112 }
  · refine ⟨by simp [hf.f4], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
    · intro o' ho' _
      simpa [hf.f4] using ho'
  · simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, plusYears, plusMonths, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    transfer := some 19910524
    others := [{ acquired := some 19901219, movedIn := some 19930112 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C94Nu7911
