import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2012-06-14 선고 2010두2395 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-14_2010두2395.md` (sha256 `21059585bb51a4e8…`).
문장 대장: `docs/acq7/ledger/2010두2395.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2010Du2395

namespace I1

/-!
## 쟁점 2010두2395-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "지목의 변경으로 인한 취득세의 납세의무자에 관한 법리를 오해한 위법이 있고"

**미증명** (no_facts): 1심 인정사실(b9~b12)에 2003. 7. 3. 신탁등기와 건물 신축·임시사용승인은 있으나, 지목변경으로 가액이 증가했다는 사실과 환지가 아니라는 사실을 적은 인정 문장이 없다(b14는 처분청의 판단, b42는 결론 문장).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "신탁법에 의한 신탁에 의하여 수탁자에게 소유권이 이전된 토지" -/
  f1 : w.subject = .landCategory

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .landCategory }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2010Du2395
