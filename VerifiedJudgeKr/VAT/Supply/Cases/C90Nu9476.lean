import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-04-09 선고 90누9476 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-09_90누9476.md` (sha256 `49e219a3a9182ef5…`).
문장 대장: `docs/vat6/ledger/90누9476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu9476

namespace I1

/-!
## 쟁점 90누9476-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "위 사업의 양도를 부가가치세법상의 재화의 공급으로 오인하여"

**미증명** (no_facts): 넘기지 않은 권리·의무의 목록이 없어 excluded를 채울 수 없다. 다만 `identityKept` 평가와 거래일(판결문에 1987. 12. 27. 사업양도계약, 1988. 1. 17. 이전등기)을 함께 옮기면 Excluded가 설 수 있다. 다툼 자체의 평가라 받을지는 사람이 정할 일이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "임대용 건물을 소유하고 부동산임대업을 경영" -/
  f1 : w.business = some .rental
  /-- [s8] 원문: "임대용 건물을 소유하고" -/
  f2 : w.object = some .building
  /-- [s8] 원문: "소유권이전등기를 경료한 사실" -/
  f3 : w.cause = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    object := some .building
    cause := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C90Nu9476
