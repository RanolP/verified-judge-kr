import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2003-09-05 선고 2001두7855 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-05_2001두7855.md` (sha256 `67a93ff1718a2502…`).
문장 대장: `docs/nts14/ledger/2001두7855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2001Du7855

namespace I1

/-!
## 쟁점 2001두7855-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s9] 원문: "이 사건 처분이 적법하다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: license_income
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 회사가 소득을 얻었다 하여 관할 세무관서에 매년 법인세를 신고·납부" -/
  f1 : .holder ∈ w.titled
  /-- [s12] 원문: "원고들은 이 사건 회사의 소속변리사" -/
  f2 : .behind ∈ w.patentAttorneys
  /-- [s12] 원문: "사실상 공동으로 업무를 수행한 사실" -/
  f3 : .behind ∈ w.operated
  /-- [s9] 원문: "1994.분부터 1997.분까지" -/
  f4 : w.date = some 19971231
  /-- [s9] 원문: "피고들은 1999. 6. 8.부터 같은 해 7. 14.까지 사이에, 이 사건 회사의 수입으로 계상한 변리사업무 수입금액을 원고들의 사업수입으로 보아, 원고들에게 1994.분부터 1997.분까지의 종합소득세를 부과" -/
  f5 : w.taxed = some .behind

theorem holding (w : World) (hf : Findings w) : PatentIncomeToIndividual w := by
  exact ⟨⟨19971231, hf.f4, by decide⟩, hf.f2, hf.f3, hf.f1, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    patentAttorneys := [.behind],
    operated := [.behind],
    date := some 19971231,
    taxed := some .behind }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2001Du7855
