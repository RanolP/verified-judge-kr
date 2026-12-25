import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1992-09-22 선고 91누4355 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-22_91누4355.md` (sha256 `fa217e70317063ab…`).
문장 대장: `docs/gift48/ledger/91누4355.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C91Nu4355

namespace I1

/-!
## 쟁점 91누4355-1 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s10] 원문: "원심의 위 판단은 정당"

**미증명** (no_facts): 장기간이 걸린다는 주무부장관의 인정 자체가 없었는지, 인정을 받고 보고만 하지 않았는지 판결문 문장이 분명하지 않다. 인정 여부를 정해 넣으면 판결에 없는 전제가 된다. 2년 기한의 구법 사후관리 규칙도 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "용도에 사용하지 아니하였음을 이유로" -/
  f1 : w.used = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    used := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C91Nu4355
