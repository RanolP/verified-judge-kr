import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2006-07-13 선고 2004두4604 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-13_2004두4604.md` (sha256 `2c9d7c6e9e9f9434…`).
문장 대장: `docs/pit39/ledger/2004두4604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2004Du4604

namespace I4

/-!
## 쟁점 2004두4604-4 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 근로를 제공한 날(Item.deemedBonus의 worked)이 판결문에 없다. 원심 대구고법 2003누1210(a47, a48)에는 처분청이 2000년 귀속으로 종합소득세를 부과했다는 처분 내용만 있다. 그 귀속연도를 근로 제공일의 연도로 옮기면 처분의 귀속연도를 전제로 받는 것이라 결론이 정해진다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "사외유출된 소득금액의 귀속자" -/
  f1 : w.item = Item.deemedBonus

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.deemedBonus }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.TimingTransfer.Cases.C2004Du4604
