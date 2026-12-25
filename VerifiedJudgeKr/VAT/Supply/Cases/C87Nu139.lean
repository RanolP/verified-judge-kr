import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1987-07-21 선고 87누139 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-21_87누139.md` (sha256 `5027a6dc57dd7bb5…`).
문장 대장: `docs/vat6/ledger/87누139.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C87Nu139

namespace I1

/-!
## 쟁점 87누139-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s14] 원문: "이 사건 건물에 대한 지분권의 양도는 부가가치세의 과세대상이 아니라고"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 채무 인수와 지분·물품·부대시설 일체 양도는 인정되지만 승계하지 않은 것의 전부를 말하는 문장이 없고, '사업전체에 대한 지분 양도'라는 평가를 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "대지, 건물에대한 원고의 지분" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "관광요정을 경영하여 오다가" -/
  f2 : w.business = some .otherTaxable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .otherTaxable }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C87Nu139
