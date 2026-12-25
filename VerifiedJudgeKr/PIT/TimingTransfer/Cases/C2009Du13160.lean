import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2011-09-08 선고 2009두13160 (종합 소득세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-08_2009두13160.md` (sha256 `85ea593fb5186887…`).
문장 대장: `docs/pit39/ledger/2009두13160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2009Du13160

namespace I1

/-!
## 쟁점 2009두13160-1 — 이전 시험(사후 검증)

법원의 결론: 결론을 내지 않았다

**미증명** (court_undetermined): 회수불능이 객관적으로 명백하게 되었다고 "볼 여지가 많다"며 환송했고 적법 여부를 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "10억 원을 대여하고 2개월 후 그에 대한 이자 10억 원" -/
  f1 : w.item = Item.loanInterest
  /-- [s21] 원문: "2004년 귀속 종합소득세" -/
  f2 : w.year = some 2004
  /-- [s21] 원문: "약정 변제기일인 2004. 10. 18." -/
  f3 : w.dueDate = some 20041018
  /-- [s21] 원문: "종합소득세 185,176,130원을 부과하는 이 사건 처분" -/
  f4 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest
    year := some 2004
    dueDate := some 20041018
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2009Du13160
