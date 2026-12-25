import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2002-10-25 선고 2001두1536 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-10-25_2001두1536.md` (sha256 `278fbe8fbd182776…`).
문장 대장: `docs/pit39/ledger/2001두1536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2001Du1536

namespace I1

/-!
## 쟁점 2001두1536-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (other): 다툼은 잔대금 회수불능 여부이고, "회수불능이 아니다"라는 판단을 전제로 받으면 이 쟁점의 결론을 받는 것이 된다. 귀속 과세기간도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지를 대금 305,000,000원에 매도하기로 하는 매매계약" -/
  f1 : w.item = Item.capital
  /-- [s8] 원문: "1993. 2. 2. 소외 2의 요청에 의하여 위 잔금을 지급받지 않은 상태에서 소외 2 앞으로 이 사건 토지에 관한 소유권이전등기를 경료" -/
  f2 : w.registered = some 19930202

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.capital
    registered := some 19930202 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2001Du1536
