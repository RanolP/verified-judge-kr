import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1983-10-25 선고 83누104 (부과가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-10-25_83누104.md` (sha256 `6ceca19b9459f465…`).
문장 대장: `docs/vat6/ledger/83누104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C83Nu104

namespace I1

/-!
## 쟁점 83누104-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "이에 대하여는 과세할 수 없는 것이라고 할 것이다"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 한 사업장 안의 한 종목 사업을 '권리, 의무일체를 포괄하여' 양도했다는 인정은 사업양도의 정의를 말하는 것이고 승계하지 않은 것의 목록이 아니다. 전제로 받으면 곧 결론이라 증명하지 않았다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 한 종목 양도도 사업의 양도라는 말은 이 사건 적용 문장(s9 "위 인정과 같이 …")뿐이고, 더한 술어는 양도 단위라는 사실을 되풀이할 뿐 BusinessTransfer의 요건으로 걸리지 않았다. '포괄하여'를 승계하지 않은 것이 없다(excluded = [])로 옮기는 문제도 남는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "귀금속소매업 부분의 재고품, 상품진열대등 비품" -/
  f1 : w.object = some .movable
  /-- [s8] 원문: "대금 16,000,000원에 양도" -/
  f2 : w.cause = some .sale
  /-- [s8] 원문: "위 시계 및 귀금속소매업을 경영하여" -/
  f3 : w.business = some .retail

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .sale
    business := some .retail }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C83Nu104
