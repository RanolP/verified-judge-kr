import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-07-11 선고 2012두28414 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2012두28414.md` (sha256 `7dc72c8636370e3c…`).
문장 대장: `docs/acq7/ledger/2012두28414.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2012Du28414

namespace I1

/-!
## 쟁점 2012두28414-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s19] 원문: "원고에게는 취득세 납세의무가 성립하지 않는다"

**미증명** (other): 다툼은 3자간 등기명의신탁인지 계약명의신탁인지(계약당사자 확정)이다. ¬buyerParty는 그 판단 하나가 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "그들 명의로 이 사건 토지를 매수하여" -/
  f1 : w.subject = .property

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2012Du28414
