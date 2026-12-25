import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2013-05-24 선고 2012두29172 (종합소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-05-24_2012두29172.md` (sha256 `5f85907e2b51cef2…`).
문장 대장: `docs/pit39/ledger/2012두29172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2012Du29172

namespace I1

/-!
## 쟁점 2012두29172-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 2008년에 지급받았다는 판단은 있다(일자는 없다). 폐업보상금을 확정·수령한 때의 수입으로 보는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "폐업보상금으로 합계 319,286,660원" -/
  f1 : w.item = Item.claim
  /-- [s9] 원문: "2008년 귀속 종합소득세를 부과하는 이 사건 처분" -/
  f2 : w.year = some 2008
  /-- [s9] 원문: "2008년 귀속 종합소득세를 부과하는 이 사건 처분" -/
  f3 : w.disp = true
  /-- [s10] 원문: "지급받은 날이 속하는 2008년도" -/
  f4 : ∃ d, w.received = some d ∧ 20080101 ≤ d ∧ d ≤ 20081231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.claim
    year := some 2008
    disp := true
    received := some 20081231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2012Du29172
