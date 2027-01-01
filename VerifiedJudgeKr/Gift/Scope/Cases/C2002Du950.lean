import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2003-10-23 선고 2002두950 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-10-23_2002두950.md` (sha256 `027166c733aa42b3…`).
문장 대장: `docs/gift2/ledger/2002두950.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2002Du950

namespace I1

/-!
## 쟁점 2002두950-1 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s8] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (other): [순환] 어머니 소유 토지가 가등기·본등기를 거쳐 원고에게 이전된 것이 매수인지 증여인지가 다툼이고, "증여한 것으로 봄이 상당"이 결론 판단이다. 원고의 대위변제도 있어 무상이전을 사실만으로 말할 수 없다.
-/

end I1

namespace I3

/-!
## 쟁점 2002두950-3 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s12] 원문: "납세의무자를 달리하는 별개의 처분이라고 한 원심 판단은 정당한 것으로 수긍되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외 2에게 양도소득세를 부과하였다가 소외 1로부터 원고에게 소유권이 이전되자 다시 원고가 이를 소외 2로부터 증여받은 것으로 보아 원고에게 증여세를 부과하였다" -/
  f1 : w.reliedTaxPayer = some .otherPerson

theorem holding (w : World) (hf : Findings w) : ¬ IncomeTaxBar w := by
  simp [IncomeTaxBar, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedTaxPayer := some .otherPerson }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.ScopeLedger.Cases.C2002Du950
