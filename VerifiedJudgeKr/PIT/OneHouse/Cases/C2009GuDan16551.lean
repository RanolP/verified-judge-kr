import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2010-06-09 선고 2009구단16551 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2010-06-09_2009구단16551.md` (sha256 `58d5cc19f5a9ae84…`).
문장 대장: `docs/pit_onehouse/ledger/2009구단16551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2009GuDan16551

namespace I1

/-!
## 쟁점 2009구단16551-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s27] 원문: "이 사건 아파트는 시행령 제155조 제1항의 1세대 1주택의 특례에 해당하지 않는다고 판단된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2007. 12. 20. 이 사건 아파트를 565,000,000원에 양도하였다" -/
  f1 : w.transfer = some 20071220
  /-- [s9] 원문: "2007. 8. 29. 서울 광진구 (주소 2 생략)(이하 ‘자양동 아파트’라 한다)를 취득한 후" -/
  f2 : { acquired := some 20070829 } ∈ w.others
  /-- [s10] 원문: "원고는 2006. 9. 8. 서울 노원구 (주소 3 생략)를 취득한 것을 비롯하여 2006. 11. 10.까지 5채의 아파트(이하 ‘이 사건 임대아파트들’이라 한다)를 취득하여" -/
  f3 : ∃ l, { acquired := some 20060908, longRental := l } ∈ w.others

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  obtain ⟨l, hl⟩ := hf.f3
  apply not_oneHouse_of_not_single
  apply not_single_of_two w { acquired := some 20070829 } { acquired := some 20060908, longRental := l } hf.f2 hl
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f1]
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f1]
  · simp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20071220
    others := [{ acquired := some 20070829 }, { acquired := some 20060908 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨false, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2009GuDan16551
