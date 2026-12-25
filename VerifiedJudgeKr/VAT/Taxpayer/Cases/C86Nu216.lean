import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1986-09-09 선고 86누216 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_86누216.md` (sha256 `2194ef712af32d0c…`).
문장 대장: `docs/vat3/ledger/86누216.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C86Nu216

namespace I1

/-!
## 쟁점 86누216-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s12] 원문: "원심판결에 법리오해의 위법이 있다는 논지는 이유없다"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. "일시적" 판단이 곧 계속성 부정이다. 주택 1동 공급이라는 사실만으로 계속적 의사를 부정하는 규칙은 없다(90누7388·94누11712는 1~2회 공급에도 사업자로 봄).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "같은동 607의 24 대지위에 건평 49평의 주택 1동을 건축하여준 사실" -/
  f1 : w.supplier = some .subject
  /-- [s11] 원문: "주택 1동을 건축하여준" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "매수한 부동산대금의 지급방법으로 일시적인 것에 불과하여" -/
  a1 : ¬ w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C86Nu216
