import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-01-27 선고 2010두6083 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2010두6083.md` (sha256 `5508ccf818883576…`).
문장 대장: `docs/vat17/ledger/2010두6083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2010Du6083

namespace I1

/-!
## 쟁점 2010두6083-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s11] 원문: "그 부분 부과처분이 적법하다고 본 원심의 결론은 정당하다"

**미증명** (rule_gap): 법원은 공통매입세액의 면세사업분을 불공제한 부분을 적법하다고 보았다(s11, 당초 경정의 오류를 고친 것). 공통매입세액 안분 산식이 규칙에 없어 `common`만으로는 불공제 사유가 서지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공통매입세액 중 면세사업에 해당하는 부분의 매입세액을 불공제한 부분" -/
  a1 : Use.common ∈ w.usedFor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedFor := [Use.common] }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2010Du6083
