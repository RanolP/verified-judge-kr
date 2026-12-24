import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2017-06-15 선고 2014두6111 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-06-15_2014두6111.md` (sha256 `70c5dcd6279add2a…`).
문장 대장: `docs/vat6/ledger/2014두6111.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2014Du6111

namespace I1

/-!
## 쟁점 2014두6111-1 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s17] 원문: "그와 같은 신탁설정에 따른 거래가 있었다는 사정만으로는 부가가치세 과세대상이 존재한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: beneficiary_no_supply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "부동산처분신탁계약(이하 ‘이 사건 신탁계약’이라 한다)을 체결" -/
  f1 : w.cause = some .trustSettlement

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_cause hf.f1 (by simp [TransferCause])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .trustSettlement }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2014Du6111
