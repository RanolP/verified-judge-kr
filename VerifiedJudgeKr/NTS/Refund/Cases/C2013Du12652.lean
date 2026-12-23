import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2015-08-27 선고 2013두12652 (양도소득세등부과처분)

원문: precedent-kr `세무/대법원/대법원_2015-08-27_2013두12652.md` (sha256 `5413ddf13a0722e9…`).
문장 대장: `docs/nts45/ledger/2013두12652.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2013Du12652

namespace I1

/-!
## 쟁점 2013두12652-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s13] 원문: "이 사건 각 주식양수도 계약이 소멸된다거나 이 사건 주식의 양도가 위와 같은 환매로 인하여 없어진 것처럼 취급할 수 없다"

**미증명** (rule_gap): 판결문에는 경정청구가 나오지 않는다(국세기본법 제45조의2는 참조조문에만 있다). 법원이 판단한 것은 양도소득세 부과처분 취소소송에서 '환매약정에 따른 환매는 별개의 매매라서 당초 양도가 없어지지 않는다'는 양도소득세 과세요건(자산의 양도)의 법리이고, 경정청구의 청구권자·사유·기간 가운데 어느 것도 판단하지 않았다. 규칙에는 이 법리가 없다. 환매(별개의 매매)를 가리키는 Event 생성자도 없어서, 법원이 '계약의 해제가 아니다'라고 본 이 환매를 rescissionLater 등으로 옮길 수 없다. 결론 '부정'은 옛 추출을 따른 것이고, 판결문이 말한 결론은 '양도가 없어진 것으로 취급할 수 없다'이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 2010. 4. 1. 원고에게 이 사건 주식의 양도에 관하여 양도소득세를 부과한 이 사건 처분" -/
  f1 : w.determined = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    determined := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2013Du12652
