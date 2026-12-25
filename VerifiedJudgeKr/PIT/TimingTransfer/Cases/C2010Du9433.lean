import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2012-06-28 선고 2010두9433 (종합소득세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-28_2010두9433.md` (sha256 `06f8e26cebb42b3a…`).
문장 대장: `docs/pit39/ledger/2010두9433.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2010Du9433

namespace I1

/-!
## 쟁점 2010두9433-1 — 이전 시험(사후 검증)

법원의 결론: 결론을 내지 않았다

**미증명** (court_undetermined): 시행령 제51조 제7항 적용대상이어서 과세대상이 될 수 없다고 "볼 여지가 있다"며 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "15억 원을 대여하기로 하면서 3개월분 선이자" -/
  f1 : w.item = Item.loanInterest
  /-- [s20] 원문: "2004년도 귀속 종합소득세 105,409,800원을 증액·경정하는 이 사건 처분" -/
  f2 : w.year = some 2004
  /-- [s20] 원문: "증액·경정하는 이 사건 처분" -/
  f3 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest
    year := some 2004
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2010Du9433
