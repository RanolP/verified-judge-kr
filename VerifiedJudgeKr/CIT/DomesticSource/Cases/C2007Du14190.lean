import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2010-01-28 선고 2007두14190 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-28_2007두14190.md` (sha256 `acfb2ef9147cbfab…`).
문장 대장: `docs/cit93/ledger/2007두14190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2007Du14190

namespace I1

/-!
## 쟁점 2007두14190-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 시험문제·소프트웨어가 (나)목 노하우인지가 쟁점이고, 법원은 "노하우로 볼 수 있다"는 종합 판단으로 결론을 냈다. 비공개성 같은 원자 사실은 적혀 있지 않다. 부가가치세 대리납부 부분(파기)은 이 영역의 쟁점이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고를 소외 1 회사의 피용인이나 대리인이 아닌 독립된 계약자" -/
  f1 : w.asserted = .royalty
  /-- [s10] 원문: "원고는 △△△ 멀티캠퍼스를 운영하면서" -/
  f2 : w.usedInKR = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    usedInKR := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2007Du14190
