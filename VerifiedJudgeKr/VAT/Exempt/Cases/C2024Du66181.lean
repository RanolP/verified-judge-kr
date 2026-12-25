import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2025-06-12 선고 2024두66181 (부가가치세부과처분취소[원고가 부가가치세 면제 대상인 예술창작품이 포함되어 있는 용역의 공급을 부가가치세 면세 대상로 오인하였는데, 이에 대한 가산세를 면할 정당한 사유가 있는지 문제된 사안])

원문: precedent-kr `세무/대법원/대법원_2025-06-12_2024두66181.md` (sha256 `b8afb99d61d015b2…`).
문장 대장: `docs/vat26/ledger/2024두66181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2024Du66181

namespace I1

/-!
## 쟁점 2024두66181-1 — 검증용(사후 검증)

법원의 결론: 면세 대상이 아니다
[s10] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이"

**미증명** (rule_gap): 예술창작품과 심의통과 업무가 하나의 종합 용역인지 구분되는 공급인지를 가르는 기준이 조문·법리에 없다. '구분되는 독자성이 없다'는 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 예술창작품의 제작·설치까지 마침으로써 건물 준공이 이루어지게 하는 종합적인 용역을 공급하는 것을 내용으로 하였고" -/
  f1 : w.activity = .artworkPackage

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .artworkPackage }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2024Du66181
