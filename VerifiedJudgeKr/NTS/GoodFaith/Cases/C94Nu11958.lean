import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1996-06-28 선고 94누11958 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-06-28_94누11958.md` (sha256 `2517b8bf930bd110…`).
문장 대장: `docs/nts15/ledger/94누11958.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C94Nu11958

namespace I1

/-!
## 쟁점 94누11958-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이다
[s19] 원문: "원심의 위와 같은 판단은 수긍할 수 있고"

**미증명** (other): [순환] 수긍한 원심 판단은 "금반언·신의칙에 위배된다"는 결론 하나뿐이고 요건별 판단이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "서울특별시장이 정부의 건자재 수급 및 물가안정을 위한 건축허가 제한 대상이라는 이유로 위 신청서를 반려하여" -/
  f1 : w.reliedActs = [.other]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C94Nu11958
