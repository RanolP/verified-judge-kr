import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1983-07-12 선고 82누239 (행정처분취소(갑종근로소득세등부과처분))

원문: precedent-kr `세무/대법원/대법원_1983-07-12_82누239.md` (sha256 `3f1fe01eeb641955…`).
문장 대장: `docs/cit67/ledger/82누239.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C82Nu239

namespace I1

/-!
## 쟁점 82누239-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s8] 원문: "원심의 위 사실인정과 판단은 모두 수긍이 가고"

**미증명** (rule_gap): s8의 인정사실 안에 그 가수금이 '가공부채로 계상되어 있다가' 상계로 소멸했다는 구절이 있다. 이를 nominalDebt로 옮기면 NominalDebtRetention은 서지만, 목표가 그 전제와 장부 처리의 결합이라 순환이다. 장부 처리 사실에서 명목만의 채무를 끌어내는 규칙은 없다. 이 구절을 사실로 볼지는 사람 확인이 필요하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "당시의 대표이사이던 이계성의 가수금 명목으로 원고 회사에게 입금" -/
  f1 : w.booking = some .insiderCredit

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .insiderCredit }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C82Nu239
