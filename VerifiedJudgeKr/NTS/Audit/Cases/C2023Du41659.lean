import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2025-02-13 선고 2023두41659 (양도소득세부과처분취소[과세전적부심사 예외사유를 명시한 구 국세기본법(2020. 12. 29. 법률 제17758호로 개정되기 전의 것) 제81조의15 제3항 제3호 규정과 관련하여 국세부과 제척기간 만료일까지 3개월 이하인 기간에 과세예고통지를 생략한 채 이루어진 과세처분이 위법한지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2023두41659.md` (sha256 `5dcd8f2660029d2a…`).
문장 대장: `docs/nts81/ledger/2023두41659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2023Du41659

namespace I1

/-!
## 쟁점 2023두41659-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s28] 원문: "과세예고통지를 생략한 이 사건 처분이 위법하다는 원심의 판단은 정당하다"

**미증명** (no_facts): 다툼(제척기간 3개월 이하가 과세예고통지의 예외인지)은 규칙 NoticeExcuse에 옮겼다. 빠진 사실: 납세고지 세액(100만 원 이상)과 처분일. 둘 다 NoticeTarget에 필요한데 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "2013년 귀속 양도소득세" -/
  f1 : w.dispTax = .income
  /-- [s28] 원문: "과세예고통지를 생략한 이 사건 처분" -/
  f2 : w.noPreNotice = true
  /-- [s28] 원문: "제3호 규정의 예외사유" -/
  f3 : w.noticeRaised = some [.limitation]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .income
    noPreNotice := true
    noticeRaised := some [.limitation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2023Du41659
