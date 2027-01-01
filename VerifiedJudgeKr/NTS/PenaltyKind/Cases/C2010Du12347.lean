import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2012-10-18 선고 2010두12347 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-18_2010두12347.md` (sha256 `97233c7fec7e6f63…`).
문장 대장: `docs/nts47/ledger/2010두12347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2010Du12347

namespace I2

/-!
## 쟁점 2010두12347-2 — 보정용

법원의 결론: 적법
[s26] 원문: "원고들의 위와 같은 주장은 받아들여질 수 없는 것임이 분명하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s65] 원문: "이 사건 신고불성실가산세" -/
  f1 : w.kind = some .underReport
  /-- [s15] 원문: "2006. 5. 3. 소외인 소유이던" -/
  f2 : w.giftOn = some 20060503
  /-- [s13] 원문: "2005. 4. 29. 어머니 소외인 소유이던" -/
  f3 : w.priorGiftOn = some 20050429
  /-- [s17] 원문: "2005. 10. 18.에야 위 증여계약의 합의해제를 이유로 소유권이전등기의 말소등기를 마친 이상" -/
  f4 : w.priorGiftRescindedOn = some 20051018
  /-- [s13] 원문: "그에 관한 증여세로 각 58,342,020원을 신고하고 2005. 7. 25. 이를 납부하였다" -/
  f5 : w.priorGiftTaxPaid = some 58342020
  /-- [s15] 원문: "제2부동산의 가액만을 기준으로 산출한 증여세액" -/
  f6 : w.priorGiftAdded = some false
  /-- [s15] 원문: "2006. 5. 3. 소외인 소유이던" -/
  f7 : w.priorGiftSameDonor = some true
  /-- [s13] 원문: "2005. 7. 11. 피고에게 그에 관한 증여세로 각 58,342,020원을 신고하고" -/
  f8 : w.priorGiftReportedOn = some 20050711

theorem holding (w : World) (hf : Findings w) : Imposable w := by
  unfold Imposable; rw [hf.f1]
  refine Or.inr (Or.inr (Or.inr ⟨_, hf.f2, _, _, _, hf.f3, hf.f4, hf.f8, by decide, by decide, by decide, hf.f7, hf.f6, Or.inr ⟨_, hf.f5, by decide⟩⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    giftOn := some 20060503
    priorGiftOn := some 20050429
    priorGiftRescindedOn := some 20051018
    priorGiftTaxPaid := some 58342020
    priorGiftAdded := some false
    priorGiftSameDonor := some true
    priorGiftReportedOn := some 20050711 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2010두12347-4 — 보정용

법원의 결론: 위법
[s65] 원문: "그 부과처분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: noticeDetail
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s64] 원문: "이 사건 신고불성실가산세와 납부불성실가산세를 부과한" -/
  f1 : w.kind = some .filingDefault
  /-- [s64] 원문: "위 각 가산세가 종류별로 구분되지 아니한 채 그 합계액이 본세액과 별도로 기재되어 있을 뿐이고, 위 각 가산세의 산출근거도 기재되어 있지 않은 사실" -/
  f2 : w.noticeTotalOnly = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s65] 원문: "달리 그 하자가 보완되거나 치유되었다고 볼 사정도 없으므로" -/
  a1 : ¬ w.noticeDefectCured

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact ha.a1 (h.2.2.1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .filingDefault
    noticeTotalOnly := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2010두12347-5 — 보정용

법원의 결론: 위법
[s65] 원문: "그 부과처분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: noticeDetail
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s64] 원문: "이 사건 신고불성실가산세와 납부불성실가산세를 부과한" -/
  f1 : w.kind = some .unpaid
  /-- [s64] 원문: "위 각 가산세가 종류별로 구분되지 아니한 채 그 합계액이 본세액과 별도로 기재되어 있을 뿐이고, 위 각 가산세의 산출근거도 기재되어 있지 않은 사실" -/
  f2 : w.noticeTotalOnly = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s65] 원문: "달리 그 하자가 보완되거나 치유되었다고 볼 사정도 없으므로" -/
  a1 : ¬ w.noticeDefectCured

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact ha.a1 (h.2.2.1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid
    noticeTotalOnly := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.NTS.PenaltyKind.Cases.C2010Du12347
