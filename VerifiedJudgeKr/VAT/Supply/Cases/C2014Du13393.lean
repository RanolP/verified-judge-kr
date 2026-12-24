import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2017-06-15 선고 2014두13393 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-06-15_2014두13393.md` (sha256 `8726ce0c52f03362…`).
문장 대장: `docs/vat6/ledger/2014두13393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2014Du13393

namespace I1

/-!
## 쟁점 2014두13393-1 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s18] 원문: "신탁재산의 이전과 구별되는 재화의 공급이 별도로 존재한다고 볼 수 없다"

**미증명** (rule_gap): 다툼은 분양대금 환급 때 원고→대한주택보증의 별도 공급이 있었는지다. '환급 사정만으로는 신탁재산 이전과 구별되는 별도 공급이 없다'는 법리(s10)가 규칙에 없다. 수탁자가 나중에 제3자에게 처분한 사실(actor=trustee)로 ¬Supplied를 보이면 다툼이 된 환급 시점의 거래를 말하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 신탁계약을 체결한 다음" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2014Du13393
