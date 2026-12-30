import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1996-05-08 선고 96도221 (특정범죄가중처벌등에관한법률위반(뇌물)(변경된 죄명 뇌물공여)·뇌물공여)

원문: precedent-kr `형사/대법원/대법원_1996-05-08_96도221.md` (sha256 `23b9e57d33261b17…`).
문장 대장: `docs/confisc48/ledger/96도221.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C96Do221

namespace I1

/-!
## 쟁점 96도221-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s25] 원문: "특정되지 않아 이를 몰수할 수 없었으므로 그 가액을 추징할 수 없는 것임에도"

**미증명** (no_facts): 약속한 승용차대금이 특정되지 않았다는 것(s25)은 원심이 간과했다고 이 법원이 처음 한 판단이고 결론의 유일한 이유라, 전제로 받으면 순환이다. 인정사실은 "승용차대금 명목으로 금 14,000,000원을 약속"(s21)뿐이고 거기서 불특정을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "위 형법 조항에 의하여 위 피고인으로부터 위 각 금품의 가액을" -/
  f1 : w.basis = .bribe134
  /-- [s21] 원문: "승용차대금 명목으로 금 14,000,000원을 뇌물로 제공하기로 약속하였고" -/
  f2 : w.link = some .bribeOffered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    link := some .bribeOffered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C96Do221
