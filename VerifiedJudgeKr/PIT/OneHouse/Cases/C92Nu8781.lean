import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-10-27 선고 92누8781 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-10-27_92누8781.md` (sha256 `03e2742f3d70c7fb…`).
문장 대장: `docs/pit_onehouse/ledger/92누8781.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu8781

namespace I1

/-!
## 쟁점 92누8781-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원고가 종전주택을 헐어내고 이 사건 건물을 신축한 경위도 살피지 아니한 채 원고의 주장을 배척한 원심판결에는"

**미증명** (court_undetermined): 대법원은 주택이 너무 낡아 헐고 신축한 경우에는 제15조 제11항 신설 전에도 신·구주택 거주기간을 통산한다는 법리를 밝히고, 원심이 신축 경위를 살피지 않았다는 심리 미진을 이유로 '이 범위 안에서' 파기환송했다. 비과세 여부의 결론은 내지 않았다. 참고: 규칙의 Res는 신축 경위(노후로 인한 재건축인지)를 묻지 않으므로 위 인정사실만으로 규칙상 PeriodOk w가 나오지만, 이것은 법원이 환송 뒤 심리에 맡긴 부분이어서 증명으로 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "1989.10.31. 양도한 사실을 확정하고" -/
  f3 : w.transfer = some 19891031
  /-- [s8] 원문: "1988.8.24. 종전주택을 헐어내고 그 자리에 이 사건 건물을 신축하여 계속 거주하다가" -/
  f4 : w.rebuilt = true
  /-- [s8] 원문: "원고가 1978.5.20. 이 사건 토지와 그 지상의 종전주택을 취득하여 거주하던 중" -/
  f5 : w.priorAcquired = some 19780520
  /-- [s12] 원문: "기존건물을 취득한 후 10년이나 거주하다가" -/
  f6 : ∃ p, w.priorResMonths = some p ∧ 120 ≤ p

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19891031
    rebuilt := true
    priorAcquired := some 19780520
    priorResMonths := some 120 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Nu8781
