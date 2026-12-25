import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-04-13 선고 93누562 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-04-13_93누562.md` (sha256 `5eccfaed6e027ad2…`).
문장 대장: `docs/pit_onehouse/ledger/93누562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu562

namespace I1

/-!
## 쟁점 93누562-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s8] 원문: "신·구주택의 거주기간을 통산하여야 하고 신주택의 거주기간만에 의할 것은 아니라 할 것이므로"

**미증명** (no_facts): 판결문은 신·구주택 거주기간 통산의 법리와 '같은 취지의 원심판결은 정당하다'는 판단만 적었다. 이 사건 주택을 헐고 다시 지었다는 사실, 종전 주택·신축 주택의 취득일과 거주기간, 양도일, 세대의 다른 주택 유무를 말하는 구절이 없어 PeriodOk w(Res·HoldBy)도 Single w도 끌어낼 수 없다. 양도일이 none이면 RefDate를 정하지 않으므로(UnknownDateRef) 반대 결론(¬ OneHouse w)도 증명되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "구 소득세법(1990. 12. 31. 법률 제4281호로 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4281
  /-- [s8] 원문: "같은법시행령(1991. 12. 31. 대통령령 제13194호로 개정되기 전의 것) 제15조" -/
  f2 : w.decreeBefore = some 13194
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 13194 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu562
