import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2025-03-27 선고 2023두37896 (부가가치세가산세부과처분취소청구의소[실질과세의 원칙을 적용하여 거래를 재구성할 수 있는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-03-27_2023두37896.md` (sha256 `6091be228d397cca…`).
문장 대장: `docs/nts14/ledger/2023두37896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2023Du37896

namespace I1

/-!
## 쟁점 2023두37896-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "요건을 모두 충족한다고 볼 여지가 크다"

**미증명** (court_undetermined): "볼 여지가 크다"며 심리하라고 파기환송해 처분의 적법 여부를 정하지 않았다. 옛 값(lawful)과 다르게 결론 없음으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고 등의 자금 부담으로 매수한" -/
  f1 : .holder ∈ w.funded
  /-- [s15] 원문: "분양대행수수료 명목으로 취득하였다" -/
  f2 : .holder ∈ w.received

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.holder],
    received := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2023Du37896
