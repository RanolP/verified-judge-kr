import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2002-06-28 선고 2000두7896 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-06-28_2000두7896.md` (sha256 `eb555499a9cd2f9b…`).
문장 대장: `docs/acq7/ledger/2000두7896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2000Du7896

namespace I1

/-!
## 쟁점 2000두7896-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s10] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (vocab_gap): 원고 명의 소유권보존등기의 원인(주택분양보증에 따른 사업주체 지위)을 나타내는 Cause 값이 없다. sale로 적으면 지어낸 원인이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 아파트의 사용검사를 받고" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "원고 명의로 소유권보존등기를 경료한" -/
  f2 : w.registeredOwn

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2000Du7896
