import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2020-06-25 선고 2017두58991 (종합소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-06-25_2017두58991.md` (sha256 `ff7e3bd1007394a1…`).
문장 대장: `docs/nts45/ledger/2017두58991.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2017Du58991

namespace I2

/-!
## 쟁점 2017두58991-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s30] 원문: "원심으로서는 위 원고가 소외 1 등으로부터 수령한 각 이자를 소외 1 등에게 반환하였는지 여부를 따져 본 다음, 위 거부처분의 위법 여부를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 법원은 원고 3의 경정청구가 적법한지(대여계약 취소가 후발적 사유가 되는지) 결론을 내지 않았다. 취소가 적법하더라도 받은 이자를 반환하지 않고 보유하고 있으면 이자소득이 여전히 존재한다고 하면서, 반환 여부를 심리하지 않았다는 이유로 파기환송했다. 규칙에도 '받은 이익을 반환했는지'에 대응하는 요건이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2015. 6. 12. 피고들에게 당초 처분에 대한 각 경정청구를 하였다" -/
  f1 : w.claimDate = some 20150612
  /-- [s9] 원문: "나머지 원고들에게는 각 2008년 내지 2010년 귀속 종합소득세 등 부과처분을 하였다" -/
  f2 : w.levy = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20150612
    levy := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Refund.Cases.C2017Du58991
