import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2008-07-24 선고 2006두10023 (법인세경정신청거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-07-24_2006두10023.md` (sha256 `57d2a80ae1b71740…`).
문장 대장: `docs/nts45/ledger/2006두10023.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2006Du10023

namespace I1

/-!
## 쟁점 2006두10023-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s13] 원문: "원심판결에는 법 제45조의2 제2항 소정의 후발적 경정청구사유에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1992 내지 1995 사업연도의 법인세 부과처분을 취소한 이 사건 확정판결" -/
  f1 : w.event = .ruling .judgment
  /-- [s12] 원문: "1996 사업연도 법인세에 대한 관계에서" -/
  f2 : w.taxYear = some 1996
  /-- [s12] 원문: "1996 사업연도 법인세에 대한 관계에서" -/
  f3 : w.levy = .corporate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고의 법인세 신고 당시의 사실관계를 바탕으로 그 손금귀속시기만을 달리 본 피고의 손금귀속방법이 위법하다고 판단하여 부과처분을 취소한 이 사건 확정판결은 법 제45조의2 제2항 제1호 소정의 판결에 포함되지 않는다고 봄이 상당하다" -/
  a1 : ¬ w.aboutBasis
  /-- [s12] 원문: "이 사건 확정판결은 1996 사업연도 법인세에 대한 관계에서 법 제45조의2 제2항 제5호, 시행령 제25조의2 제1호 내지 제4호 소정의 후발적 경정청구사유에도 해당하지 않는다고 봄이 상당하다" -/
  a2 : ¬ w.similar

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ SubsequentOk w := by
  have _ := hf.f2
  have _ := hf.f3
  apply not_subsequent_of_not_ground
  intro hg
  simp only [Ground, hf.f1] at hg
  rcases hg with h | h
  · exact ha.a1 h.1
  · exact ha.a2 h.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .judgment
    taxYear := some 1996
    levy := .corporate }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2006Du10023
