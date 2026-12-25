import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-07-14 선고 98두7404 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-14_98두7404.md` (sha256 `ea1fb08bcf64fa36…`).
문장 대장: `docs/pit_onehouse/ledger/98두7404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C98Du7404

namespace I1

/-!
## 쟁점 98두7404-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s7] 원문: "이 사건 주택의 매매에 대하여 양도소득세가 비과세 된다고 볼 수 없다고 한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제6항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "1993. 3. 12. 이 사건 주택을 매도한 것이므로" -/
  f3 : w.transfer = some 19930312
  /-- [s7] 원문: "원고의 모 소외 1은 남편 소외 2와 함께 원고와 별개의 세대를 구성하고 있다가 소외 2가 1989. 2. 5. 사망하자 협의분할에 의하여 소외 2 소유의 서울 송파구 ○○동(지번 생략) 주택을 상속받았고, 이 사건 주택을 소유하고 있던 원고가 1989. 4. 29. 위 ○○동 주택으로 주거를 옮겨" -/
  f4 : w.others = [{ owner := .family, how := .inherited, acquired := some 19890205, movedIn := some 19890429 }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "위 ○○동 주택으로 주거를 옮겨 소외 1과 1세대를 이룬 다음" -/
  a1 : w.coLiving { owner := .family, how := .inherited, acquired := some 19890205, movedIn := some 19890429 }
  /-- [s7] 원문: "1세대를 구성하고 있던 원고와 소외 1이 상속에 의하여 주택을 취득한 것이 아니어서" -/
  a2 : ¬ w.specialApplies { owner := .family, how := .inherited, acquired := some 19890205, movedIn := some 19890429 }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { owner := .family, how := .inherited, acquired := some 19890205, movedIn := some 19890429 }
  · refine ⟨by simp [hf.f4], ?_, ?_⟩
    · refine ⟨Or.inr (Or.inr ⟨rfl, ha.a1⟩), by simp [IsHouse], ?_⟩
      intro t ht
      simp [hf.f3] at ht
      subst ht
      simp [Holding.heldAt]
    · intro o' ho' _
      simpa [hf.f4] using ho'
  · have h2 := ha.a2
    simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, plusYears, plusMonths, hf.f2, hf.f3, h2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19930312
    others := [{ owner := .family, how := .inherited, acquired := some 19890205, movedIn := some 19890429 }]
    specialApplies := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C98Du7404
