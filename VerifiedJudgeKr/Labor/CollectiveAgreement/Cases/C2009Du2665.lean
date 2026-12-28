import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2011-07-28 선고 2009두2665 (재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2011-07-28_2009두2665.md` (sha256 `29945795224b4cb6…`).
문장 대장: `docs/cba32/ledger/2009두2665.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2009Du2665

namespace I1

/-!
## 쟁점 2009두2665-1 — 검증용(사후 검증)

법원의 결론: 실효된 뒤에도 그 조항이 근로계약의 내용으로 남아 있다
[s31] 원문: "원고와 위 참가인들 사이의 근로계약의 내용으로서 유효하게 존속한다고 하겠고"

**미증명** (no_facts): 실효된 뒤 새 단체협약·취업규칙이 없고 참가인들의 개별 동의도 없었다고 인정한 구절이 없다. s31은 '새로운 단체협약이 체결되거나 개별적인 근로자의 동의를 얻지 아니하는 한'이라는 조건으로만 말한다(after = unchanged 없음). 존속한다는 판단에서 거꾸로 unchanged를 받으면 순환이다. 단체협약이 실효되었고 재계약 조항이 개별적인 노동조건이라는 부분은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "‘비정규직의 재계약은 시간제 업무보조원의 준칙과 계약직규정에 의하되 본인이 계속 근무를 원할 시에는 근무성적 평점에 의하여 계약기간에 관계없이 계속 근무하게 할 수 있다’고 정하였고" -/
  f1 : w.clause = some .contractRenewal
  /-- [s30] 원문: "이 사건 단체협약은 2006. 9. 10. 자로 실효된 사실" -/
  f2 : w.lapseUndisputed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : AfterLapse w ∧ ∃ c, w.clause = some c ∧ Individual c := by
  exact ⟨Or.inr hf.f2, _, hf.f1, by simp [Individual]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .contractRenewal
    lapseUndisputed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2009Du2665
