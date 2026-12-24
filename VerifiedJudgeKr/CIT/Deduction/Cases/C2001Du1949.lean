import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2004-03-18 선고 2001두1949 (법인세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-03-18_2001두1949.md` (sha256 `f4c22e899b7b5734…`).
문장 대장: `docs/cit19/ledger/2001두1949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2001Du1949

namespace I1

/-!
## 쟁점 2001두1949-1 — 보정용

법원의 결론: 손금에 산입한다
[s10] 원문: "원고는 이 사건 법인세 신고를 함에 있어 무효인 위 시행령 규정에 터잡아 택지초과소유부담금을 손금에 산입하지 아니함으로써 당해연도 법인세 과세표준 및 세액을 과다하게 신고한 것이므로 피고는 그에 따른 감액경정청구를 받아들여야 한다고 판단한 것은 정당하고"

**미증명** (no_facts): 부담금을 실제로 납부했거나 납부할 의무가 있다는 인정 문장이 판결문에 없다(시행령 무효와 감액경정 의무만 말한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것" -/
  f1 : w.oldLaw = true
  /-- [s10] 원문: "택지초과소유부담금을 손금에 산입하지 아니함으로써" -/
  f2 : w.publicCharge = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.publicCharge = true := by
  exact hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldLaw := true
    publicCharge := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2001Du1949
