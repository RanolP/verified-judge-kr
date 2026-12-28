import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1995-09-15 선고 95누6014 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-09-15_95누6014.md` (sha256 `ba9bf26c1b462aa4…`).
문장 대장: `docs/devcharge5/ledger/95누6014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C95Nu6014

namespace I1

/-!
## 쟁점 95누6014-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s9] 원문: "같은 취지에서 원심이 이 사건 토지 중 공동주택 부분 부지의 개발사업완료시점의 지가를 위 같은 법 제10조 제2항 및 같은법시행령 제9조 제3항 제1호, 제4항 후단의 규정에 따라 산정·판단한 조치는 정당하고"

**미증명** (no_facts): 이 사건 공동주택을 언제 누구에게 분양했는지, 처분이나 원심이 어느 날을 종료 시점으로 삼았는지 인정한 구절이 없다. 준공검사 전에 분양을 완료한 경우라는 말은 일반 법리 문장(s8)에만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "1993.6.11. 법률 제4563호로 개정되기 전의 것" -/
  f1 : w.oldActApplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C95Nu6014
