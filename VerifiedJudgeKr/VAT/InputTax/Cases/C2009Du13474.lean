import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-01-20 선고 2009두13474 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-20_2009두13474.md` (sha256 `682d1eccbf764b27…`).
문장 대장: `docs/vat17/ledger/2009두13474.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2009Du13474

namespace I3

/-!
## 쟁점 2009두13474-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 원고가 부정거래를 알았거나 중대한 과실로 몰랐는지 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 금지금 중 수출된 부분에 관하여 영세율 적용을 이유로 그 매입세액의 공제·환급을 구하였으나" -/
  f1 : w.zeroRatedSales = some true
  /-- [s32] 원문: "그 매출세액을 국가에 납부하지 아니하고 폐업해 버린 사실" -/
  f2 : w.upstreamFraud = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    zeroRatedSales := some true
    upstreamFraud := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.InputTax.Cases.C2009Du13474
