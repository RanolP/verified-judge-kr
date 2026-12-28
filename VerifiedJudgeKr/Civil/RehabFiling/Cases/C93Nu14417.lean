import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1994-03-25 선고 93누14417 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-25_93누14417.md` (sha256 `1c20bcac5d910955…`).
문장 대장: `docs/rehab152/ledger/93누14417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C93Nu14417

namespace I1

/-!
## 쟁점 93누14417-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s10] 원문: "위 조세채권이 정리채권으로서 실권 소멸되었다고 판단한 원심판결은 정당하고"

**미증명** (no_facts): 정리계획인가의 결정이 있었다는 구절이 없다(confirmed). 정리채권이고 신고가 없었다는 것까지만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주원농산 주식회사에 대하여 회사정리 개시결정이 된 1988.5.19." -/
  f1 : w.act = .cra
  /-- [s10] 원문: "회사정리 개시결정이 된 1988.5.19." -/
  f2 : w.commence = some 19880519
  /-- [s10] 원문: "각 조세채권" -/
  f3 : w.tax = true
  /-- [s10] 원문: "1987년 1기분 부가가치세 금 6,832,800원, 1986년 사업연도분 법인세 금 510,890원" -/
  f4 : w.cause = some .taxPeriod
  /-- [s10] 원문: "1987년 1기분 부가가치세 금 6,832,800원, 1986년 사업연도분 법인세 금 510,890원" -/
  f5 : ∃ d, w.causeOn = some d ∧ d ≤ 19871231
  /-- [s10] 원문: "피고가 이를 신고한 바 없으므로" -/
  f6 : w.filed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.filedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Rehab118 w ∧ Absent w := by
  obtain ⟨d, hd, hle⟩ := hf.f5
  refine ⟨⟨?_, ?_⟩, Or.inl hf.f1, Or.inl ?_⟩
  · simp only [CauseBefore, hd, hf.f2]
    exact Or.inl (Nat.lt_of_le_of_lt hle (by decide))
  · simp only [hf.f4]
  · simp only [NotFiled, hf.f7, hf.f6]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19880519
    tax := true
    cause := some .taxPeriod
    causeOn := some 19870630
    filed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C93Nu14417
