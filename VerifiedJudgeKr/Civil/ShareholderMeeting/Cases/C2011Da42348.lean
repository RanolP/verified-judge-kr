import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2013-09-26 선고 2011다42348 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-09-26_2011다42348.md` (sha256 `963b987bd40bb4e6…`).
문장 대장: `docs/shmeet376/ledger/2011다42348.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2011Da42348

namespace I1

/-!
## 쟁점 2011다42348-1 — 보정용

법원의 결론: 회사가 해임으로 인한 손해를 배상해야 한다
[s9] 원문: "이 사건 해임에는 정당한 해임사유가 존재하지 아니한다고 판단하였다"

**미증명** (rule_gap): 규칙의 NoJustCause는 불화 등 주관적 신뢰관계의 상실뿐인 경우에만 선다. 이 판결은 업무추진비 등의 부적절한 집행이라는 잘못이 있어도 직무수행에 장해가 될 객관적 상황에 이르지 않으면 정당한 이유가 없다고 했고, 이를 담는 규칙이 없다. 정당한 이유가 없다는 판단 자체를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고의 상임감사인 원고는 이 사건 해임 이후인" -/
  f1 : w.office = some .auditor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .auditor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2011Da42348
