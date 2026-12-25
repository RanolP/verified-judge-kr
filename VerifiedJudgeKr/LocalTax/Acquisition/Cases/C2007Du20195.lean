import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2010-02-25 선고 2007두20195 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-25_2007두20195.md` (sha256 `0260604c692f9503…`).
문장 대장: `docs/acq7/ledger/2007두20195.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2007Du20195

namespace I1

/-!
## 쟁점 2007두20195-1 — 보정용

법원의 결론: 성립하지 않는다
[s12] 원문: "원심의 이러한 사실인정과 판단은 정당하고"

**미증명** (other): 다툼은 시설투자예치금 납부가 새 골프회원권의 취득인지이다. 이를 가르는 것은 "새 회원권 취득으로 볼 수 없다"는 판단 하나뿐이고 그것이 곧 결론이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "회원들에게 시설투자예치금 명목으로 개보수공사비의 분담금을 납부하게 하고" -/
  f1 : w.subject = .property

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2007Du20195
