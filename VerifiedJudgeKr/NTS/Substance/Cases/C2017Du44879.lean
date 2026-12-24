import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-10-12 선고 2017두44879 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-10-12_2017두44879.md` (sha256 `bb515f9c288ce63c…`).
문장 대장: `docs/nts14/ledger/2017두44879.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2017Du44879

namespace I1

/-!
## 쟁점 2017두44879-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s13] 원문: "원심의 위와 같은 판단"

**미증명** (rule_gap): WWP 분담금의 실질이 상표권 사용 대가인지가 다툼이다. 지출 용도·마케팅계약에서 대가성을 끌어내는 규칙이 없고, 성격 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "나이키(NIKE)’ 상표가 부착된" -/
  f1 : .holder ∈ w.operated
  /-- [s12] 원문: "미국 본사 등이 전 세계지역에 걸친 마케팅서비스를 담당하는 것으로 규정" -/
  f2 : .third ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.holder],
    managed := [.third] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2017Du44879
