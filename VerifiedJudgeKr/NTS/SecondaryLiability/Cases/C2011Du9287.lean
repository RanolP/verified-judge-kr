import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2012-12-26 선고 2011두9287 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-26_2011두9287.md` (sha256 `b5de79b181f753e8…`).
문장 대장: `docs/nts39/ledger/2011두9287.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2011Du9287

namespace I1

/-!
## 쟁점 2011두9287-1 — 보정용

법원의 결론: 제2차 납세의무를 지지 않는다
[s10] 원문: "원고는 그 납세의무 성립일이 2007. 6. 30. 또는 2007. 12. 31.인 이 사건 부가가치세 등에 대하여 제2차 납세의무를 부담하는 과점주주에 해당하지 않는다고 판단하였다"

**미증명** (no_facts): 법원은 (가)목(권리의 실질적 행사)만 판단했다. 1999~2011년 제39조 제1항 제2호에는 (나)목(경영의 사실상 지배)과 (다)목(가·나목 해당자의 배우자·직계존비속)도 있는데, 원고가 거기에 해당하지 않는다는 구절이 없어 ¬ Obligor39가 증명되지 않는다. 성립일 현재 원고 명의의 주식이 없었다는 점(양도·명의개서)은 뒤에 양도계약이 취소되어 소유 여부를 법원이 정하지 않았으므로 '본인 보유 없음'으로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(2008. 12. 26. 법률 제9263호로 개정되기 전의 것) 제39조 제1항 제2호 (가)목" -/
  f1 : w.lawBefore = some 9263
  /-- [s10] 원문: "원고로서는 이 사건 주식에 관한 주주권을" -/
  f2 : w.role = .shareholder
  /-- [s10] 원문: "그 납세의무 성립일이 2007. 6. 30. 또는 2007. 12. 31.인 이 사건 부가가치세 등" -/
  f3 : w.accrualDate = 20070630 ∨ w.accrualDate = 20071231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고로서는 이 사건 주식에 관한 주주권을 행사할 수 있는 지위에 있지 아니하였으므로" -/
  a1 : ¬ w.exercises

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w → w.controlsMgmt ∨ w.principalCovered := by
  intro h
  cases h with
  | unlimited h => simp [hf.f2] at h
  | pre1993 hv _ => simp [Pre1993, hf.f1] at hv
  | largest1994 hv _ _ _ => simp [Y1994, hf.f1] at hv
  | control1994 hv _ _ => simp [Y1994, hf.f1] at hv
  | household1994 hv _ _ _ => simp [Y1994, hf.f1] at hv
  | officer1994 hv _ _ => simp [Y1994, hf.f1] at hv
  | exercise1999 _ _ h => exact absurd h ha.a1
  | control1999 _ _ h => exact Or.inl h
  | family1999 _ _ _ h => exact Or.inr h
  | exercise2012 _ _ h => exact absurd h ha.a1
  | dominant2021 hv _ _ => simp [Y2021, hf.f1] at hv
  | coop2025 hv _ _ => simp [Y2025, hf.f1] at hv

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9263
    role := .shareholder
    accrualDate := 20070630 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2011Du9287
