import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1998-07-10 선고 97누20946 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-07-10_97누20946.md` (sha256 `54356ea435628b95…`).
문장 대장: `docs/devcharge5/ledger/97누20946.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu20946

namespace I1

/-!
## 쟁점 97누20946-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s10] 원문: "부과종료시점을 공동주택의 사용검사일로 본 것은 정당하고"

**미증명** (no_facts): 준공인가보다 이른 사유(분양·착공·임시사용승인)가 있었는지, 원고가 어느 시점을 주장했는지, 사업 내용과 종료일이 어떤지 말하는 구절이 없다. 판결은 임시사용승인일만 예외로 둔 시행령이 유효하다고 하고 사용검사일을 종료시점으로 본 원심을 수긍했을 뿐이다. 규칙에는 준공인가일이 원칙이라는 것을 바로 결론으로 내는 목표도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "부과종료시점을 공동주택의 사용검사일로 본 것" -/
  f1 : w.assumedEnd = some .approval
  /-- [m1] 원문: "개발이익환수에관한법률(1993. 6. 11. 법률 제4563호로 개정된 것) 제9조 제3항" -/
  f2 : w.oldActApplied = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .approval
    oldActApplied := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu20946
