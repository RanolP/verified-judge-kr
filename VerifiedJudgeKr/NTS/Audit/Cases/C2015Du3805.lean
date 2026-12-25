import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2017-12-13 선고 2015두3805 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-13_2015두3805.md` (sha256 `3a0c9eec0069f597…`).
문장 대장: `docs/nts81/ledger/2015두3805.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2015Du3805

namespace I4

/-!
## 쟁점 2015두3805-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s41] 원문: "이 사건 증여세 조사가 위법한 재조사에 해당하는지를 판단하였어야 했다"

**미증명** (court_undetermined): 법원은 2001년 주식변동조사가 원고의 증여세에 대한 세무조사였다고 볼 수 있다고 하나(s40), 2010년 증여세 조사가 실질적인 세무조사였는지는 더 심리하라며 파기환송했다(s40 뒷부분, s41). 규칙의 LaterAudit가 확정되지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "원고를 상대로 이 사건 주식의 양수 및 인수 경위에 관하여 질문조사를 실시하고" -/
  f1 : w.priorDirectContact = true
  /-- [s38] 원문: "과세에 필요한 직접·간접의 자료를 수집하는 일련의 행위를 하였음" -/
  f2 : w.priorCollected = some true
  /-- [s21] 원문: "주식변동에 대한 세무조사" -/
  f3 : w.priorFormalAudit = true
  /-- [s22] 원문: "2010. 10. 14.부터 2010. 11. 2.까지" -/
  f4 : ∃ d, w.auditStart = some d ∧ 20101014 ≤ d
  /-- [s22] 원문: "2011. 2. 1. 이 사건 명의신탁에 대하여" -/
  f5 : w.dispDate = some 20110201
  /-- [s22] 원문: "원고에게 증여세를 부과하는 이 사건 처분" -/
  f6 : w.dispTax = .gift
  /-- [s22] 원문: "증여세 조사를 실시하고" -/
  f7 : w.basedOnAudit = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDirectContact := true
    priorCollected := some true
    priorFormalAudit := true
    auditStart := some 20101014
    dispDate := some 20110201
    dispTax := .gift
    basedOnAudit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS81.Cases.C2015Du3805
