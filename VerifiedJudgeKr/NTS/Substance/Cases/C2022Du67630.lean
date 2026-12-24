import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2025-08-14 선고 2022두67630 (재산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2025-08-14_2022두67630.md` (sha256 `5896fe8cb62208f1…`).
문장 대장: `docs/nts14/ledger/2022두67630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2022Du67630

namespace I1

/-!
## 쟁점 2022두67630-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s23] 원문: "이러한 원심판단은 정당하고"

**미증명** (rule_gap): 위탁자 지위 이전이 가장행위인지가 다툼 자체다. 가장행위 법리(2013두15583)는 있으나 그 판단 하나를 받으면 곧 결론이고, 대가 10만 원·회복 가능성 등에서 가장행위를 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2021. 6. 1." -/
  f1 : w.date = some 20210601
  /-- [s12] 원문: "수탁자들 앞으로 이 사건 각 신탁계약을 원인으로 한 소유권이전등기" -/
  f2 : .third ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.third],
    date := some 20210601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2022Du67630
