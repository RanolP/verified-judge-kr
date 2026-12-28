import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2000-06-09 선고 98다13747 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_2000-06-09_98다13747.md` (sha256 `2eb3d6a2ae47debe…`).
문장 대장: `docs/cba32/ledger/98다13747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C98Da13747

namespace I1

/-!
## 쟁점 98다13747-1 — 보정용

법원의 결론: 실효된 뒤에도 그 조항이 근로계약의 내용으로 남아 있다
[s13] 원문: "이 사건과 같은 경우 퇴직한 근로자가 기존 단체협약의 임금에 관한 부분을 1년 넘게 적용받는 결과가 된다고 하여 임금에 관한 단체협약의 유효기간을 1년으로 정하고 있는 노동조합법에 위반된 것이라고 할 수 없는바"

**미증명** (no_facts): 임금 조항(개별적 노동조건)인 점만 옮길 수 있다. 종전 임금협약의 유효기간·만료일이나 실효된 사실을 인정한 구절이 없다(1년 넘게 적용받는다는 말은 상고이유에 답한 판단이다). 새 협약·취업규칙이나 개별 동의가 없었다는 구절도 없다. 새 임금협약에 해당하는 중재재정(1995. 7. 28.)은 있었고, 법원은 그것이 이미 퇴직한 원고들에게 미치지 않는다고 판단했을 뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "종전의 임금협약에 따라 임금을 지급하고" -/
  f1 : w.clause = some .wage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ c, w.clause = some c ∧ Individual c := by
  exact ⟨_, hf.f1, Or.inl rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .wage }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C98Da13747
