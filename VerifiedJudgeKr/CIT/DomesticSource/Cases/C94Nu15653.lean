import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1995-04-11 선고 94누15653 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-04-11_94누15653.md` (sha256 `fb613714329250dd…`).
문장 대장: `docs/cit93/ledger/94누15653.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C94Nu15653

namespace I1

/-!
## 쟁점 94누15653-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s8] 원문: "원심의 판단은 정당하여 수긍할 수 있고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 제공받은 것이 (나)목 노하우인지가 쟁점이고, 법원은 제반 사정을 종합해 "노하우에 해당한다"고 판단했다. 비공개성 같은 원자 사실에서 끌어내는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "사용료소득에 해당한다고 하여" -/
  f1 : w.asserted = .royalty
  /-- [s8] 원문: "소프트웨어를 금" -/
  f2 : w.object = .software

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    object := .software }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C94Nu15653
