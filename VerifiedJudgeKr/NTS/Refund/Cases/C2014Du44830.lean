import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2015-03-12 선고 2014두44830 (주세등경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-03-12_2014두44830.md` (sha256 `1ad9511fe1693262…`).
문장 대장: `docs/nts45/ledger/2014두44830.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2014Du44830

namespace I1

/-!
## 쟁점 2014두44830-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s16] 원문: "원심의 이러한 조치는 정당하고, 거기에 수입 주류의 주세에 대한 경정청구기간 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 법원은 수입 주류의 주세에 대한 경정청구에는 국세기본법 제45조의2 제1항의 3년이 아니라 구 관세법 제38조의3 제2항의 '최초로 납세신고를 한 날부터 2년'이 적용된다고 하고(s13), 납세신고일(2008. 8. 22.~2009. 1. 9.)부터 2년이 지난 2011. 3. 11. 청구라서 부적법하다고 했다. 규칙의 OrdinaryTimely는 국세기본법 제45조의2 제1항의 기간(법정신고기한이 지난 후 1~5년)만 담고 있고 관세법 특례(국세기본법 제3조 제2항, 구 관세법 제4조 제1항)는 없다. 법원이 말한 '2년이 경과'는 관세법상 기간의 도과라서 ¬ OrdinaryTimely w(국세기본법상 기간 도과)로 옮기면 구절보다 더 말하게 되어 판단 전제로도 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2011. 3. 11.에야 경정청구를 한 사실" -/
  f1 : w.claimDate = some 20110311

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20110311 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2014Du44830
