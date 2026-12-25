import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1992-02-14 선고 91누9046 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-02-14_91누9046.md` (sha256 `7b6c42ac21797424…`).
문장 대장: `docs/gift48/ledger/91누9046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C91Nu9046

namespace I1

/-!
## 쟁점 91누9046-1 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s10] 원문: "위 차액금을 원고법인의 출연목적에 사용되지 않았다고 한 결론은 정당"

**미증명** (rule_gap): 매각대금 차액을 이사장 개인 통장에 넣은 것이 출연목적 사용이 아닌지가 쟁점이다. ‘사용하지 않았다’를 전제로 받으면 결론의 반복이고, 용도를 판정하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "교육기관을 운영하는 사업을 하는 원고법인" -/
  f1 : w.recipient = some .school

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .school }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C91Nu9046
