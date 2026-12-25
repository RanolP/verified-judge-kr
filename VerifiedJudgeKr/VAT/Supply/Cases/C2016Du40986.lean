import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2018-06-28 선고 2016두40986 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-28_2016두40986.md` (sha256 `37769236ad9fa1d0…`).
문장 대장: `docs/vat6/ledger/2016두40986.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2016Du40986

namespace I1

/-!
## 쟁점 2016두40986-1 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s43] 원문: "구 부가가치세법상 재화의 공급으로 보지 않는 분할에 관한 법리오해 등 위법은 없다"

**미증명** (rule_gap): 다툼은 법인세법 제46조 요건 분할(시행령 제17조②의 사업양도)인지다. 분할 요건(독립 사업부문, 포괄 승계, 사업 계속)을 사실에서 끌어내는 규칙이 없고 그 판단들을 전제로 받으면 곧 결론이다. 일부 차입금·종업원 미승계가 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "물적 분할" -/
  f1 : w.date = 20080501
  /-- [s10] 원문: "화학제품제조 사업부문과 도시개발 사업부문" -/
  f2 : w.business = some .manufacture
  /-- [s40] 원문: "분할의 대가로 분할신설법인의 주식만을 받았다" -/
  f3 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := 20080501
    business := some .manufacture
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2016Du40986
