import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1995-11-10 선고 95누290 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-10_95누290.md` (sha256 `ed8acce283da0f79…`).
문장 대장: `docs/vat6/ledger/95누290.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C95Nu290

namespace I1

/-!
## 쟁점 95누290-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "부동산매매업을 영위한 것으로 인정된다고 판단한 것은 정당"

**미증명** (no_facts): 원심의 '판시와 같은 사실'이 판결문에 옮겨져 있지 않다. 과세기간별 취득·판매 횟수와 거래 내용이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 대지 및 여관건물의 거래" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누290-2 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s11] 원문: "사업의 양도에 해당하지 아니한다고 판단한 것은 정당"

**미증명** (rule_gap): 매매업 사업의 일환이면 사업양도가 아니라는 법리는 있으나, 매매업 여부를 끌어낼 횟수·목적의 사실이 없고 '부동산매매업의 일환'을 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 대지 및 여관건물의 거래" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C95Nu290
