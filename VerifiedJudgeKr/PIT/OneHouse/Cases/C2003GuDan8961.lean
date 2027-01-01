import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2004-09-17 선고 2003구단8961 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2004-09-17_2003구단8961.md` (sha256 `088cb89e0ed52513…`).
문장 대장: `docs/pit_onehouse/ledger/2003구단8961.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2003GuDan8961

namespace I1

/-!
## 쟁점 2003구단8961-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s46] 원문: "이 사건 철거전 주택과 신축 주택을 별개의 주택이라고 할 수 없고, 원고가 그 주택을 취득한 후 2년이 지난 후 3년 4개월이 더 지난 후에 이 사건 양도 주택을 양도한 것은 1세대 1주택의 양도라 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지상 2층 주택 1층 81.63㎡, 2층 80.55㎡, 지층 83.79㎡, 합계 245.97㎡(이하 이 대지와 주택을 합하여 '이 사건 양도 주택'이라고만 한다)를 취득하여 가지고 있다가 2002. 11. 27. 김양임에게 양도하였다" -/
  f1 : w.subject = .house
  /-- [s9] 원문: "2002. 11. 27. 김양임에게 양도하였다" -/
  f2 : w.transfer = some 20021127
  /-- [s11] 원문: "원고는 1999. 7. 14. 서울 종로구 숭인동 56-25 대 308.5㎡와 그 지상 2층 주택 1층 113.72㎡, 2층 87.17㎡, 3층 6.51㎡, 지하층 15.14㎡, 합계 222.54㎡(이 주택을 '이 사건 철거 전 주택'이라 한다)를 임의경매절차를 통하여 취득하여 가지고 있다가 2000. 초에 지상 주택을 철거하고 2000. 6. 5.에 그 지상에 건물 신축 허가를 받아 그 무렵부터 신축 공사를 시작하였다" -/
  f3 : w.others = [{ how := .rebuiltOwn, priorAcquired := some 19990714, acquired := some 20010118 }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .rebuiltOwn, priorAcquired := some 19990714, acquired := some 20010118 }
  · refine ⟨by simp [hf.f3], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f2]
    · intro o' ho' _
      simpa [hf.f3] using ho'
  · have ht := not_temp_of_late (w := w) (o := { how := .rebuiltOwn, priorAcquired := some 19990714, acquired := some 20010118 }) (a := 19990714) rfl hf.f2 (by decide) (by decide) (by decide)
    simp [ht, SpecialOk, MarriageOk, MergeOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20021127
    others := [{ how := .rebuiltOwn, priorAcquired := some 19990714, acquired := some 20010118 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2003GuDan8961
