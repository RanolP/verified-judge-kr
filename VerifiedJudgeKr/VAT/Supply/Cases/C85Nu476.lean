import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1985-10-08 선고 85누476 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-08_85누476.md` (sha256 `787f89bb066351eb…`).
문장 대장: `docs/vat6/ledger/85누476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C85Nu476

namespace I1

/-!
## 쟁점 85누476-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s11] 원문: "원심의 위 사실인정 및 그에 대한 판단은 정당하게 시인되고"

**미증명** (rule_gap): 다툼은 사업을 개시하지 않게 된 경우의 잔존재화 의제다(법 제6조④ 후단, 시행규칙 제6조③의 '등록일부터 6월'). ClosureSupply에는 미개시 간주 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 공장건물 및 그 기계를 경락받아 취득한" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "그 등록일로부터 6월이 경과하도록 재화나 용역의 공급실적이 없었던" -/
  f2 : w.heldAtClosure = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    heldAtClosure := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C85Nu476
