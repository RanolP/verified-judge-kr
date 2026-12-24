import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2026-02-26 선고 2025두34945 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-02-26_2025두34945.md` (sha256 `81673ae88db848a9…`).
문장 대장: `docs/pit80/ledger/2025두34945.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2025Du34945

namespace I1

/-!
## 쟁점 2025두34945-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s38] 원문: "세액을 과다하게 산출한 잘못이 있어 위법하다고 판단하고"

**미증명** (no_facts): 이 사건 오피스텔이 주거용으로 건축·분양되었다는 사실 문장이 없다. "주거용 건물에 해당"은 원심의 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "‘비주거용 건물신축판매’(업종코드: 703021)로 보고" -/
  f1 : w.nonResidentialRate = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nonResidentialRate := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C2025Du34945
