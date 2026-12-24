import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1987-06-23 선고 85누10 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-23_85누10.md` (sha256 `e4b85864a4b53070…`).
문장 대장: `docs/acq7/ledger/85누10.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C85Nu10

namespace I1

/-!
## 쟁점 85누10-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s16] 원문: "이 사건 취득세의 중세율의 추징은 적법하다고 판단한 조처는 정당하고"

**미증명** (rule_gap): 다툼은 연부 매도 후 제3자가 고급오락장을 설치한 경우 원고에 대한 중과세 추징이다. 중과세·추징 조문이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f1 : w.subject = .property
  /-- [s11] 원문: "이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f2 : w.cause = .sale
  /-- [s11] 원문: "이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f3 : w.buyerParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    buyerParty := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C85Nu10
