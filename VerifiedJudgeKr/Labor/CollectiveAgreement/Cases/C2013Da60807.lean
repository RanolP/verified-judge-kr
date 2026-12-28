import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-07-12 선고 2013다60807 (임금등)

원문: precedent-kr `민사/대법원/대법원_2018-07-12_2013다60807.md` (sha256 `d49c33d82669f08f…`).
문장 대장: `docs/cba32/ledger/2013다60807.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Da60807

namespace I1

/-!
## 쟁점 2013다60807-1 — 검증용(사후 검증)

법원의 결론: 실효된 뒤에도 그 조항이 근로계약의 내용으로 남아 있다
[s36] 원문: "대기시간과 휴게시간의 관계에 대한 제1차 노사합의의 내용은 여전히 원고들과 피고 사이의 근로계약의 내용으로 남아 있다고 보아야 한다"

**미증명** (no_facts): 실효 사실이 없다. s36은 '설령 제1차 노사합의의 유효기간이 도과되었다 하더라도'라고 가정으로만 말하고, 유효기간의 시작·끝이나 만료 뒤의 약정을 인정한 문장이 없어 Lapsed도 끌어낼 수 없다. 노동시간 조항이고 새 단체협약·취업규칙·개별 약정으로 바뀌지 않았다는 부분은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "제1차 노사합의서에는 이 사건 대기시간을 휴게시간으로 하고 원고들을 비롯한 조합원들이 이를 자유롭게 이용하는 것을 보장한다고 기재되어 있다" -/
  f1 : w.clause = some .hours
  /-- [s35] 원문: "제1차 노사합의를 변경하는 내용의 단체협약이나 근로계약을 체결하거나, 피고가 같은 내용의 취업규칙을 작성하지 아니한 이상" -/
  f2 : w.after = some .unchanged

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ c, w.clause = some c ∧ Individual c) ∧ w.after = some .unchanged := by
  exact ⟨⟨_, hf.f1, by simp [Individual]⟩, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .hours
    after := some .unchanged }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2013Da60807
