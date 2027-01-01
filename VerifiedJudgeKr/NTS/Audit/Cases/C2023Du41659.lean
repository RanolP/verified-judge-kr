import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2025-02-13 선고 2023두41659 (양도소득세부과처분취소[과세전적부심사 예외사유를 명시한 구 국세기본법(2020. 12. 29. 법률 제17758호로 개정되기 전의 것) 제81조의15 제3항 제3호 규정과 관련하여 국세부과 제척기간 만료일까지 3개월 이하인 기간에 과세예고통지를 생략한 채 이루어진 과세처분이 위법한지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2023두41659.md` (sha256 `5dcd8f2660029d2a…`).
원심: 서울고등법원 2023-04-06 선고 2022누34786, precedent-kr `세무/하급심/서울고등법원_2023-04-06_2022누34786.md` (sha256 `1e70362d6898543c…`).
제1심: 서울행정법원 2022-01-14 선고 2021구단51457, precedent-kr `세무/하급심/서울행정법원_2022-01-14_2021구단51457.md` (sha256 `81154e2f05318ed6…`).
문장 대장: `docs/nts81/ledger/2023두41659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2023Du41659

namespace I1

/-!
## 쟁점 2023두41659-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s28] 원문: "과세예고통지를 생략한 이 사건 처분이 위법하다는 원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: limitation_not_notice, notice_required
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "2013년 귀속 양도소득세" -/
  f1 : w.dispTax = .income
  /-- [s28] 원문: "과세예고통지를 생략한 이 사건 처분" -/
  f2 : w.noPreNotice = true
  /-- [s27] 원문: "피고가 납득할 만한 사정을 전혀 제시하지 못하는 등 제3호 규정의 예외사유에 관한 증명이 있다고 볼 수 없어" -/
  f3 : w.noticeRaised = some [.limitation, .special]
  /-- [제1심 서울행정법원 2022-01-14 선고 2021구단51457 · b12] 원문: "2019. 5. 21. 원고에게 2013년 귀속 양도소득세 427,136,720원(가산세 166,553,083원 포함)을 부과"
  상급심에서 파기·배척되지 않음: 원심(a11)이 인용한 처분 경위이고 처분일은 다툼이 없다. -/
  f4 : w.dispDate = some 20190521
  /-- [제1심 서울행정법원 2022-01-14 선고 2021구단51457 · b12] 원문: "2019. 5. 21. 원고에게 2013년 귀속 양도소득세 427,136,720원(가산세 166,553,083원 포함)을 부과"
  상급심에서 파기·배척되지 않음: 원심(a11)이 인용한 처분 경위이고 세액은 다툼이 없다. -/
  f5 : w.noticeAmount = some 427136720
  /-- [제1심 서울행정법원 2022-01-14 선고 2021구단51457 · b12] 원문: "2019. 5. 21. 원고에게 2013년 귀속 양도소득세 427,136,720원(가산세 166,553,083원 포함)을 부과"
  상급심에서 파기·배척되지 않음: 원심(a11)이 인용한 처분 경위다. -/
  f6 : w.disposition = .assessment

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "이와 같은 현저한 절차 지연에 관하여 피고가 납득할 만한 사정을 전혀 제시하지 못하는 등" -/
  a1 : ¬ w.noticeHeld .special

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoticeDefect w := by
  refine ⟨Or.inl ⟨20190521, hf.f4, by decide⟩, hf.f2, ⟨hf.f6, Or.inl ⟨427136720, 20190521, hf.f5, hf.f4, by decide, by decide⟩⟩, ?_⟩
  intro g hg h
  rw [hf.f3] at hg
  simp at hg
  rcases hg with rfl | rfl
  · exact h
  · exact ha.a1 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .income
    noPreNotice := true
    noticeRaised := some [.limitation, .special]
    dispDate := some 20190521
    noticeAmount := some 427136720
    disposition := .assessment }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2023Du41659
