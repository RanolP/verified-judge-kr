import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2017-03-16 선고 2014두8360 (부가가치세및종합소득세부과처분취소(조사행위가 '현지확인' 절차에 따른 것이더라도 재조사가 금지되는 세무조사에 해당된다고 본 사건))

원문: precedent-kr `세무/대법원/대법원_2017-03-16_2014두8360.md` (sha256 `4011810ba501db13…`).
문장 대장: `docs/nts81/ledger/2014두8360.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2014Du8360

namespace I1

/-!
## 쟁점 2014두8360-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s18] 원문: "이 사건 2차 조사는 구 국세기본법 제81조의4 제2항에 따라 금지되는 재조사에 해당하므로"

이 판결이 스스로 세운 법리로 증명함: conduct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "조사기간: 2009. 2. 2.~2009. 2. 13." -/
  f1 : ∃ d, w.auditStart = some d ∧ 20090202 ≤ d
  /-- [s9] 원문: "차명계좌로 의심되는 계좌에 관한 정보 등을 얻거나" -/
  f2 : w.priorCollected = some true
  /-- [s9] 원문: "원고의 사업장을 방문하여 원고의 직원들로부터" -/
  f3 : w.priorDirectContact = true
  /-- [s9] 원문: "컴퓨터 하드디스크를 임의로 제출받고 노트와 메모를 점검하여" -/
  f4 : w.priorInspected = true
  /-- [s9] 원문: "한 세무조사(이하 ‘이 사건 2차 조사’라 한다)에 착수하였다가" -/
  f5 : w.laterFormalAudit = true
  /-- [s9] 원문: "조사유형을 조세범칙조사로 전환한 후, 2009. 6. 1. 원고에게" -/
  f6 : w.basedOnAudit = true
  /-- [s9] 원문: "부가가치세를 부과하는 이 사건 처분" -/
  f7 : w.dispTax = .vat
  /-- [s9] 원문: "일별판매전표 및 지로판매에 의한 2005년 제1기부터 2008년 제1기까지의 매출금액에 관한 확인서" -/
  f8 : (Tax.vat, 20051) ∈ w.priorScope
  /-- [s9] 원문: "조세대상세목: 부가가치세, 조사대상기간: 2005. 4. 16.~2008. 6. 30." -/
  f9 : (Tax.vat, 20051) ∈ w.laterScope
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.reauditRaised = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "9일간에 걸쳐 2005년 제1기부터 2008년 제1기까지의 매출사실에 대하여 포괄적으로 질문조사권을 행사하고" -/
  a1 : w.priorSubstantialDuration
  /-- [s17] 원문: "실질적으로 원고의 총 매출누락 금액을 확인하기 위하여" -/
  a2 : w.priorAimedAtAssessment

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ReauditDefect w := by
  refine ⟨⟨?_, ⟨hf.f2, Or.inr ⟨hf.f3, hf.f4, ha.a1, ha.a2⟩⟩, ?_, ?_⟩, Or.inl hf.f5, hf.f6⟩
  · obtain ⟨d, hd, h⟩ := hf.f1
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · exact Or.inl ⟨20051, by rw [hf.f7]; exact hf.f8, by rw [hf.f7]; exact hf.f9⟩
  · rintro ⟨l, hl, _⟩
    rw [hf.f10] at hl
    cases hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .vat
    auditStart := some 20090202
    priorCollected := some true
    priorDirectContact := true
    priorInspected := true
    laterFormalAudit := true
    basedOnAudit := true
    priorScope := [(.vat, 20051)]
    laterScope := [(.vat, 20051)]
    priorSubstantialDuration := True
    priorAimedAtAssessment := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2014Du8360
