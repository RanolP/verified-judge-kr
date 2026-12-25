import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1988-01-19 선고 87누956 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-01-19_87누956.md` (sha256 `69dfba0ff1623893…`).
문장 대장: `docs/vat6/ledger/87누956.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C87Nu956

namespace I2

/-!
## 쟁점 87누956-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s24] 원문: "이를 개별자산의 양도라고는 볼 수 없다고 판시한 것은 정당하고"

**미증명** (no_facts): 승계에서 뺀 것이 미수금·미지급금뿐이라는 것은 '포괄적으로 양도'라는 평가에서만 나온다. 넘긴 것과 빼놓은 것의 목록이 없어 excluded를 채울 수 없다. 미수금·미지급금 제외가 영향이 없다는 점은 BusinessTransfer의 Omissible에 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 사업을 소외 회사에게" -/
  f1 : w.cause = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C87Nu956
