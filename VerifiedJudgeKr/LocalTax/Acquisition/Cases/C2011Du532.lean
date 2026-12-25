import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2013-01-10 선고 2011두532 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-01-10_2011두532.md` (sha256 `d774454dfd052c28…`).
문장 대장: `docs/acq7/ledger/2011두532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2011Du532

namespace I1

/-!
## 쟁점 2011두532-1 — 보정용

법원의 결론: 성립하지 않는다
[s22] 원문: "피고의 이 사건 처분은 위법하다"

**미증명** (rule_gap): 다툼은 비조합원용 토지의 취득시기가 등기 때인지 사용검사일(개정 시행령 제73조 제5항)인지이다. 그 시기 특칙이 규칙에 없어, 앞선 등기만으로 증명하면 다툼이 된 예외 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고 명의로 소유권이전등기를 마치면서" -/
  f1 : w.registeredEarlier

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registeredEarlier := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2011Du532
