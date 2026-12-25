import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2009-04-23 선고 2007두337 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-23_2007두337.md` (sha256 `24af66a10d45e8d6…`).
문장 대장: `docs/pit39/ledger/2007두337.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2007Du337

namespace I1

/-!
## 쟁점 2007두337-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 토지·건물·비품을 하나의 거래로 보아 전부의 귀속시기를 정하는 개념이 없다. 토지 등기가 앞서므로 사용수익일을 "가장 먼저"라고 받으면 결론을 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 건물을 신축하여 집기·비품과 함께 대금 32억 원에 일괄 양도" -/
  f1 : w.item = Item.bizAsset
  /-- [s9] 원문: "2001. 12. 31. 이 사건 토지에 관하여 소외인 앞으로 소유권이전등기" -/
  f2 : w.registered = some 20011231
  /-- [s10] 원문: "사용·수익할 수 있었던 2002. 3. 30." -/
  f3 : w.used = some 20020330

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.bizAsset
    registered := some 20011231
    used := some 20020330 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2007Du337
