import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 수원지방법원 2022-10-26 선고 2021구단7055 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/수원지방법원_2022-10-26_2021구단7055.md` (sha256 `ed31f5082ae027fa…`).
문장 대장: `docs/pit_onehouse/ledger/2021구단7055.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2021GuDan7055

namespace I1

/-!
## 쟁점 2021구단7055-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s48] 원문: "원고의 이 사건 청구는 이유 없으므로 이를 기각한다"

**미증명** (rule_gap): 이 사건의 다툼은 상속개시 당시 피상속인과 동일세대인 상속인에게 상속주택·공동상속주택 특례(시행령 제155조 제2항·제3항)가 적용되는지 하나다. 그 요건을 옮긴 규칙이 없고, 판단 전제(a1·a2)는 그 다툼에 대한 답(특례 부적용) 그 자체라서 ¬ OneHouse w까지 올리지 않는다(상급심 2023두53799-1과 같은 기준). 공동상속주택이 주택 수에 들어간다는 것(¬ Alone w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s14] 원문: "원고는 2019. 11. 15. 이 사건 양도주택을 양도하면서" -/
  f2 : w.transfer = some 20191115
  /-- [s14] 원문: "원고는 2019. 11. 15. 이 사건 양도주택을 양도하면서" -/
  f3 : w.subject = .house
  /-- [s11] 원문: "1서울 종로구 (주소 1 생략)1991. 9. 30.원고2014. 6. 30.○○동 주택2서울 양천구 (주소 2 생략)1992. 9. 5.원고(1/2), 아들 소외 2(1/2) (소외 2 거주)보유 중" -/
  f4 : w.others = [{ how := .inherited, acquired := some 20130223, disposed := some 20140630 }, { how := .inherited, acquired := some 20130223 }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "원고가 피상속인과 동일세대인 이상 이 사건 특례조항이 적용되지 않기는 마찬가지이다" -/
  a1 : ¬ w.specialApplies { how := .inherited, acquired := some 20130223 }
  /-- [s36] 원문: "이 사건에서 원고와 피상속인은 동일세대인 경우이므로 위 제2항이 적용되지 아니한다" -/
  a2 : ¬ w.specialApplies { how := .inherited, acquired := some 20130223 }

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Alone w := by
  intro h
  refine h { how := .inherited, acquired := some 20130223 } (by simp [hf.f4]) ⟨Or.inl rfl, by simp [IsHouse], fun t ht => ?_⟩
  rw [hf.f2] at ht
  cases ht
  simp [Holding.heldAt]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20191115
    others := [{ how := .inherited, acquired := some 20130223, disposed := some 20140630 }, { how := .inherited, acquired := some 20130223 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2021GuDan7055
