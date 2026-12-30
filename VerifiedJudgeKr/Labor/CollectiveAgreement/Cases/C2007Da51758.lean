import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2007-12-27 선고 2007다51758 (해고무효확인등)

원문: precedent-kr `민사/대법원/대법원_2007-12-27_2007다51758.md` (sha256 `6a8d9ed5f253421a…`).
문장 대장: `docs/cba32/ledger/2007다51758.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2007Da51758

namespace I1

/-!
## 쟁점 2007다51758-1 — 보정용

법원의 결론: 실효된 뒤에도 그 조항이 근로계약의 내용으로 남아 있다
[s9] 원문: "피고는 이 사건 단체협약 중 해고의 절차에 관한 규정에 따라야 하는 것이므로"

**미증명** (no_facts): 실효 뒤에도 해고절차 규정이 근로계약의 내용으로 남는다는 결론에는 실효 사실과, 새 단체협약·취업규칙·개별 동의가 없었다는 사실이 필요하다. s9는 '실효된 상태였다고 하더라도'라고 양보로만 말하고, 새 규범·동의에 관하여는 '…동의를 얻지 아니하는 한'이라는 조건으로만 말할 뿐 그런 것이 없었다고 인정하는 구절이 없다(AfterLapse, after = unchanged 없음). 조항이 개별적인 노동조건이라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 단체협약 중 해고의 절차에 관한 규정" -/
  f1 : w.clause = some .dismissal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ c, w.clause = some c ∧ Individual c := by
  exact ⟨_, hf.f1, by simp [Individual]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .dismissal }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2007Da51758
