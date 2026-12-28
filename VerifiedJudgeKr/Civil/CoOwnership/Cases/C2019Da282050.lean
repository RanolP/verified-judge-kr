import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2022-08-31 선고 2019다282050 (건축주명의변경절차이행청구의소)

원문: precedent-kr `민사/대법원/대법원_2022-08-31_2019다282050.md` (sha256 `66ae653d7e291acf…`).
문장 대장: `docs/coown265/ledger/2019다282050.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2019Da282050

namespace I1

/-!
## 쟁점 2019다282050-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s13] 원문: "건축주 명의변경에 대하여 피고가 동의할 의무를 부담한다고 보기 어렵다는 결론은 정당하다"

**미증명** (rule_gap): 공동건축주 명의변경에는 변경 전 건축주 전원의 동의가 필요하고 지분 양도가 있어도 나머지 공동건축주에게 동의할 의무는 없다는 법리(s8)가 규칙에 없다. 건축허가 등을 받은 지위의 변경은 공유물 자체의 처분·관리·보존이 아니어서 ActIneffective 등의 목표는 다른 말을 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "다른 공유자이자 공동건축주인 피고" -/
  f1 : w.party = some .coOwner

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .coOwner }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2019Da282050
