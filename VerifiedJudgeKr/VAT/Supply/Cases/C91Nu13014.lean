import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1992-05-26 선고 91누13014 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-26_91누13014.md` (sha256 `de0c03032cf81b7b…`).
문장 대장: `docs/vat6/ledger/91누13014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C91Nu13014

namespace I1

/-!
## 쟁점 91누13014-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s10] 원문: "사업의 양도에 해당함에 아무런 영향이 없다고 판단하였음은 정당"

**미증명** (rule_gap): 종업원 미승계를 허용하는 법리(s9)는 '동일성을 유지한 포괄 양도'를 전제하므로 Omissible에 넣지 않았고 제외 항목은 가정으로만 적혀 있다. 그 전제를 `identityKept` 평가로 받아도 거래일이 판결문에 없어 Excluded가 서지 않는다(단서 요건이 날짜에 걸려 있다). 평가를 받을지, 선고일을 거래일 상한으로 쓸지는 사람이 정할 일이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "호텔의 건물과 부지는 물론 비품 일체를 양도받으면서" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "동일한 상호로 위 호텔을 직접 경영" -/
  f2 : w.transfereeSameBusiness = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    transfereeSameBusiness := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C91Nu13014
