import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1998-04-10 선고 97다50619 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1998-04-10_97다50619.md` (sha256 `905471034d0b3552…`).
문장 대장: `docs/shmeet376/ledger/97다50619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C97Da50619

namespace I1

/-!
## 쟁점 97다50619-1 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s14] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 결의일, 출석한 의결권 수, 찬성한 의결권 수를 말하는 문장이 없어 정족수 미달(QuorumFail)을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "발행주식은 10,000원권 보통주식 30,000주이며, 위 주식보유비율은 위 소외 1 측에서 47%에 상당하는 14,100주를, 원고를 포함한 위 소외 2 측에서 53%에 상당하는 15,900주를 가지고 있었다.), 1993. 5.경 보세구역 안에 영업용 보세장치장을 설영하기 위한 자본금 조건을 충족시키기 위하여 신주 20,000주(1주의 금액 10,000원)를 발행하게 된 사실" -/
  f1 : w.total = some 50000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    total := some 50000 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C97Da50619
