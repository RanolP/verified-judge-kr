import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2006-10-02 선고 2006구단968 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2006-10-02_2006구단968.md` (sha256 `0e1ec1b6f9dab772…`).
문장 대장: `docs/pit_onehouse/ledger/2006구단968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2006GuDan968

namespace I1

/-!
## 쟁점 2006구단968-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s46] 원문: "소득세법 시행령 제155조 제1항 소정의 일시적 1세대 2주택에 해당하지 않는다고 본 이 사건 처분은 적법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것, 이하 같다)" -/
  f1 : w.decreeBefore = some 19254
  /-- [s42] 원문: "2005. 3. 15. 이를 양도하였다는 것인바" -/
  f2 : w.transfer = some 20050315
  /-- [s42] 원문: "2002. 9. 24. 이 사건 종전 주택을 취득하였다가" -/
  f3 : w.acquired = some 20020924
  /-- [s15] 원문: "2005. 3. 15. 645,000,000원에 양도하였다" -/
  f4 : w.price = some 645000000
  /-- [s42] 원문: "원고는 1987. 11. 26. 이 사건 재건축아파트를 취득하여 보유하다가 이를 이 사건 조합에 출자하여 그 대가로 2004. 9. 30. 이 사건 신축아파트를 취득하였으며" -/
  f5 : w.others = [{ how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }, { acquired := some 19951031, disposed := some 20020715 }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }
  · refine ⟨by simp [hf.f5], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f2]
    · intro o' ho' hc
      simp [hf.f5] at ho'
      rcases ho' with rfl | rfl
      · rfl
      · simp [Counts, Holding.heldAt, hf.f2] at hc
  · have ht := not_temp_of_late (w := w) (o := { how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }) (a := 19871126) rfl hf.f2 (by decide) (by decide) (by decide)
    simp [ht, SpecialOk, MarriageOk, MergeOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19254
    transfer := some 20050315
    acquired := some 20020924
    price := some 645000000
    others := [{ how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }, { acquired := some 19951031, disposed := some 20020715 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2006GuDan968
