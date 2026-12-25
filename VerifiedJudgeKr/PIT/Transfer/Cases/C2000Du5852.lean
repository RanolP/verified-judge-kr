import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2002-04-23 선고 2000두5852 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-23_2000두5852.md` (sha256 `552f15016d71870b…`).
문장 대장: `docs/pit88/ledger/2000두5852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2000Du5852

namespace I1

/-!
## 쟁점 2000두5852-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s10] 원문: "원심이, 원고가 소외인과 동업계약을 체결하여"

**미증명** (rule_gap): 다툼은 토지 소유자들과 공사업자의 계약이 동업계약(조합 출자)인지였고 양도시기(제척기간)가 거기에 달려 있었다(s7, s10). form = partnershipContribution을 받으면 그 성격 판단을 전제로 정한다. 조합계약을 원자 사실로 가르는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 소유인 이 사건 대지지분" -/
  f1 : w.asset = some .realEstate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InScope w := by
  simp [InScope, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2000Du5852
