import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2025-09-25 선고 2025두33121 (2차납세의무자지정및납세고지처분취소[체납법인의 법인세 납세의무 성립 당시 회생절차 진행 중에 있던 과점주주에 대하여 제2차 납세의무자 지정 및 체납법인세 납부 고지를 한 사건])

원문: precedent-kr `세무/대법원/대법원_2025-09-25_2025두33121.md` (sha256 `af607c8f1aa867f8…`).
문장 대장: `docs/nts39/ledger/2025두33121.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2025Du33121

namespace I1

/-!
## 쟁점 2025두33121-1 — 검증용(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s28] 원문: "원고가 체납법인의 2019 사업연도 법인세에 대한 제2차 납세의무자 지위에 있지 않다고 보아 이 사건 처분을 위법하다고 본 원심의 결론은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(2020. 12. 22. 법률 제17650호로 개정되기 전의 것) 제39조" -/
  f1 : w.lawBefore = some 17650
  /-- [s10] 원문: "주식회사 △△△(이하 ‘체납법인’이라 한다)는 빌리지 분양업을 영위하는 주식회사이고, 원고는 체납법인의 지분 100%를 보유한 주식회사이다" -/
  f2 : w.role = .shareholder
  /-- [s10] 원문: "원고는 체납법인의 지분 100%를 보유한" -/
  f3 : ({ rel := .self, bp := 10000 } : Holder) ∈ w.holders
  /-- [s27] 원문: "법인세 납세의무의 성립일인 2019. 12. 31." -/
  f4 : w.accrualDate = 20191231
  /-- [s11] 원문: "2023. 7. 31. 원고가 체납법인의 과점주주라는 이유로 원고를 체납법인의 체납액에 대한 제2차 납세의무자로 지정하고, 749,391,070원을 납부하도록 원고에게 고지하였다" -/
  f5 : w.noticeDate = 20230731
  /-- [s11] 원문: "지정납부기한(2차 지정납부기한) 2023. 4. 30.으로 정하여 경정·고지하였는데" -/
  f6 : w.primaryDue = 20230430

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "이로 인해 원고는 체납법인에 대해 그 보유주식에 기하여 경영상의 영향력을 행사할 수 없었다" -/
  a1 : ¬ w.exercises

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_2012_of_not_exercises w 17650 hf.f1 (by decide) (by decide) (by simp [hf.f2]) ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 17650
    role := .shareholder
    holders := [{ rel := .self, bp := 10000 }]
    accrualDate := 20191231
    noticeDate := 20230731
    primaryDue := 20230430 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2025Du33121
