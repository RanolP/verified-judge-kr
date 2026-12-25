import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2012-12-27 선고 2012두19229 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-27_2012두19229.md` (sha256 `773ca788ce329405…`).
문장 대장: `docs/acq7/ledger/2012두19229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2012Du19229

namespace I1

/-!
## 쟁점 2012두19229-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "그 취득시기에 관한 법리를 오해한 위법이 있고"

**미증명** (rule_gap): 다툼은 토지거래허가구역 토지를 법인이 언제 취득했는지(잔금지급일 대 허가일)이다. 규칙에 법인의 취득시기(허가의 소급효) 조문이 없고 corpHasProperty를 받으면 곧 결론이다. 이전 최고비율 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 소외 회사의 발행주식" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2012Du19229
