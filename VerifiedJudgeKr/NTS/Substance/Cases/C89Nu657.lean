import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1990-10-23 선고 89누657 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-23_89누657.md` (sha256 `8482601099434f6a…`).
문장 대장: `docs/nts14/ledger/89누657.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C89Nu657

namespace I2

/-!
## 쟁점 89누657-2 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s13] 원문: "위 법규정을 적용하여 판시와 같이 증여로 본 것은 정당"

**미증명** (rule_gap): 결론 이유가 증명책임(주장하는 쪽이 증명하지 못함)이다. 증명책임을 담는 규칙이 없고, "증거 없음"을 반대 사실로 바꾸지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 명의의 소유권이전등기" -/
  f1 : .holder ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C89Nu657
