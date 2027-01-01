import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2010-03-25 선고 2007두20867 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두20867.md` (sha256 `09ecfdae3991cacf…`).
문장 대장: `docs/cit28/ledger/2007두20867.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2007Du20867

namespace I1

/-!
## 쟁점 2007두20867-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s15] 원문: "이 사건 사채의 발행에 의하여 획득한 자금이 수신자금에 해당하지 않는다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: private_placement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "동부증권이 이 사건 사채를 총액인수 및 매출하기로 약정하여 동부증권으로부터 사채총액을 납입받아 같은 날 이 사건 사채를 발행한 사실" -/
  f1 : w.fromSpecificLender = true

theorem holding (w : World) (hf : Findings w) : CountedBorrowing w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fromSpecificLender := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2007Du20867
