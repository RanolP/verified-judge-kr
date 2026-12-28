import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2009-02-12 선고 2008다70336 (해고무효확인등)

원문: precedent-kr `민사/대법원/대법원_2009-02-12_2008다70336.md` (sha256 `8658fdd6182a6495…`).
문장 대장: `docs/cba32/ledger/2008다70336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2008Da70336

namespace I1

/-!
## 쟁점 2008다70336-1 — 검증용(사후 검증)

법원의 결론: 실효된 뒤에도 그 조항이 근로계약의 내용으로 남아 있다
[s17] 원문: "여전히 원고들과 피고 사이의 근로계약의 내용으로서 유효하게 존속하였다고 본 원심의 판단은 정당하고"

**미증명** (no_facts): 실효에 관한 s17은 '해지통보 및 소정 기간의 경과로 실효되었다고 하더라도'라는 양보 표현이고 실효를 인정한 사실 문장이 따로 없다. 또 '신 단체협약이 체결되기까지는'이라고만 하여 그때까지 새 취업규칙이나 개별 근로자의 동의가 없었다고 인정한 구절이 없다(after = unchanged 없음). 조항이 개별적인 노동조건이라는 부분만 법원의 판단을 받아 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "구 단체협약 제111조는 개별적인 노동조건에 관한 부분이므로" -/
  a1 : w.clause = some .otherIndividual

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∃ c, w.clause = some c ∧ Individual c := by
  exact ⟨_, ha.a1, by simp [Individual]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .otherIndividual }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2008Da70336
