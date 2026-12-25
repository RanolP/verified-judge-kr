import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2011-04-28 선고 2010두27622 (종합 소득세 부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-28_2010두27622.md` (sha256 `85f50fc0095266f2…`).
문장 대장: `docs/pit39/ledger/2010두27622.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2010Du27622

namespace I3

/-!
## 쟁점 2010두27622-3 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 제1차 합의일(권리를 행사할 수 있게 된 날)과 처분 내용이 판결문의 이 부분에 날짜로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 양도청구권은 원고의 용역제공의 대가로 사업소득" -/
  f1 : w.item = Item.claim
  /-- [s25] 원문: "2003년 당시 이 사건 양도청구권에 관한 소득 5억 원이 귀속" -/
  f2 : w.year = some 2003

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.claim
    year := some 2003 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.TimingTransfer.Cases.C2010Du27622
