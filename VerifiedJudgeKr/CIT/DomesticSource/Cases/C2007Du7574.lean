import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2010-01-28 선고 2007두7574 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-28_2007두7574.md` (sha256 `8c1fba3fba505d66…`).
문장 대장: `docs/cit93/ledger/2007두7574.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2007Du7574

namespace I1

/-!
## 쟁점 2007두7574-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s13] 원문: "원심의 판단은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 제공받은 것이 (나)목 노하우인지가 쟁점이고, 법원은 제반 사정을 종합해 "노하우에 해당한다"고 판단했다. 비공개성 같은 원자 사실에서 끌어내는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 쟁점금원은 시험문제 및 시험실시에 필요한 소프트웨어의 사용대가로 실반에게 지급한 것" -/
  f1 : w.asserted = .royalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2007Du7574
