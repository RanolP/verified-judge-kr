import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2025-02-13 선고 2023두51700 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2023두51700.md` (sha256 `00f9642416c8c3f3…`).
문장 대장: `docs/nts81/ledger/2023두51700.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2023Du51700

namespace I1

/-!
## 쟁점 2023두51700-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s21] 원문: "과세예고통지를 생략한 채 이루어진 위 처분이 위법하다는 원심의 판단은 정당하다"

**미증명** (no_facts): 빠진 사실: 납세고지 세액(100만 원 이상)과 처분일. 둘 다 NoticeTarget에 필요한데 판결문에 없다(2014 사업연도 법인세 부과처분이라는 것만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "법인세 부과처분" -/
  f1 : w.dispTax = .corp
  /-- [s20] 원문: "법인세 부과처분" -/
  f2 : w.disposition = .assessment
  /-- [s21] 원문: "과세예고통지를 생략한 채 이루어진 위 처분" -/
  f3 : w.noPreNotice = true
  /-- [s20] 원문: "3개월 이하의 기간에 이르는 사정을 초래하고, 이를 이유로" -/
  f4 : w.noticeRaised = some [.limitation]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .corp
    disposition := .assessment
    noPreNotice := true
    noticeRaised := some [.limitation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2023Du51700
