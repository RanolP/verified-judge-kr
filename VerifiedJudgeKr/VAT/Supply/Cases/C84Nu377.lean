import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1984-12-26 선고 84누377 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-26_84누377.md` (sha256 `b7289a2869e47a31…`).
문장 대장: `docs/vat6/ledger/84누377.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C84Nu377

namespace I1

/-!
## 쟁점 84누377-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "부가가치세의 과세대상이 되는 것이므로"

**미증명** (no_facts): 덤핑 8㎥ 값만 받고 10㎥를 실어 준 것은 '비록 논지와 같이 …하였다고 하더라도'라는 가정이라 인정사실이 아니고(원심 인정은 평균 적재량), 증여 여부가 곧 다툼이다. 무상 제공 사실을 말하는 인정 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 모래야적장에 적재하였다가 이를 판매하여 왔는데" -/
  f1 : w.business = some .otherTaxable
  /-- [s9] 원문: "채취한 모래" -/
  f2 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C84Nu377
