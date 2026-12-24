import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2001-02-09 선고 99두5580 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-02-09_99두5580.md` (sha256 `5a7df643c195b20a…`).
문장 대장: `docs/prop107/ledger/99두5580.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C99Du5580

namespace I1

/-!
## 쟁점 99두5580-1 — hold-out(사후 검증)

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s11] 원문: "소유권의 귀속이 분명하지 아니하여 소유권자를 알 수 없는 경우"

**미증명** (no_facts): 소유권 귀속 자체의 분쟁이나 공부상 소유자의 행방불명이 없다는 사실이 판결문에 없다. 분양회사의 원시취득은 이 사건 적용 판단이고, 그것만 전제로 받으면 결론과 거의 같다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 각 아파트에 입주하였다" -/
  f1 : w.uses = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    uses := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C99Du5580
