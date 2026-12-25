import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2010-09-30 선고 2010두8669 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-30_2010두8669.md` (sha256 `959cd3e28914a965…`).
문장 대장: `docs/acq7/ledger/2010두8669.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2010Du8669

namespace I1

/-!
## 쟁점 2010두8669-1 — 보정용

법원의 결론: 성립하지 않는다
[s27] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (other): 다툼은 법인의 자기주식 취득으로 지분율이 오른 것이 주주의 "주식 취득"인지이다. sharesAcquired를 거짓으로 두면 다툼이 된 배제가 필드에 숨는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "발행주식총수가 460,000주였는데" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2010Du8669
