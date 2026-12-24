import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2016-11-10 선고 2016두31920 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-11-10_2016두31920.md` (sha256 `7bc7483f799a6784…`).
문장 대장: `docs/nts48/ledger/2016두31920.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2016Du31920

namespace I1

/-!
## 쟁점 2016두31920-1 — 검증용(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s36] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 다툼: 가공순환거래를 알지 못한 위탁자에게 확인의무 위반이 있어 정당한 사유가 없는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심의 확인의무 게을리(s22)는 정당한 사유 없음의 판단 자체다. 인식이 요건이 아니라는 법리(s10)는 부과요건에 관한 것이다. 법원은 월 합계 세금계산서 부분은 파기했으므로(s46~s49) 이 쟁점의 penalty는 처분 전체의 적법이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "실물거래 없이 공급가액 합계 232,728,167,591원의 가공세금계산서 233장을 수취하고" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Penalty.Cases.C2016Du31920
