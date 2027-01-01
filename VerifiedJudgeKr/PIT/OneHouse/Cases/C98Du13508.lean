import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-12-08 선고 98두13508 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-08_98두13508.md` (sha256 `d8d25206702b4edb…`).
문장 대장: `docs/pit_onehouse/ledger/98두13508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C98Du13508

namespace I1

/-!
## 쟁점 98두13508-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "원고의 위 아파트 양도에 대하여 소득세법시행령 제155조 제1항이 정한 양도소득세 비과세의 요건에 해당하지 아니한다고 본 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: rebuild_not_other
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "다가구주택에 대한 사용검사 후인 1996. 2. 28. 이를 양도하였다는 것인바" -/
  f3 : w.transfer = some 19960228
  /-- [s8] 원문: "1989. 11. 1. 같은 구 (주소 2 생략) 소재 상아아파트 2동 902호를 취득하였다가" -/
  f4 : w.acquired = some 19891101
  /-- [s8] 원문: "1989. 11. 1. 같은 구 (주소 2 생략) 소재 상아아파트 2동 902호를 취득하였다가" -/
  f5 : w.subject = .house ∧ w.apartment = true
  /-- [s8] 원문: "원고는 1976. 8. 6. 서울 강남구 (주소 1 생략) 소재 단독주택을 취득하여 소유하다가 1995. 9. 27. 이를 헐고 그 곳에 다가구주택을 신축하여 1996. 2. 6. 사용검사를 마쳤고" -/
  f6 : ∃ a, a ≤ 19960206 ∧ w.others = [{ how := .rebuiltOwn, priorAcquired := some 19760806, acquired := some a }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  obtain ⟨a, hle, ho⟩ := hf.f6
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .rebuiltOwn, priorAcquired := some 19760806, acquired := some a }
  · refine ⟨by simp [ho], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
      exact Nat.le_trans hle (by decide)
    · intro o' ho' _
      simpa [ho] using ho'
  · have ht := not_temp_of_late (w := w) (o := { how := .rebuiltOwn, priorAcquired := some 19760806, acquired := some a }) (a := 19760806) rfl hf.f3 (by decide) (by decide) (by decide)
    simp [ht, SpecialOk, MarriageOk, MergeOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19960228
    acquired := some 19891101
    apartment := true
    others := [{ how := .rebuiltOwn, priorAcquired := some 19760806, acquired := some 19960206 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C98Du13508
