import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1981-12-22 선고 81누6 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-12-22_81누6.md` (sha256 `75bb07de2d990fea…`).
문장 대장: `docs/rehab152/ledger/81누6.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C81Nu6

namespace I1

/-!
## 쟁점 81누6-1 — 보정용

법원의 결론: 개시 전의 원인으로 생긴 회생채권(정리채권)이 아니다
[s10] 원문: "본건 갑종근로소득세의 조세채권은 본건 정리절차가 개시된 후의 원인으로 생긴 것이라 할 것이니"

이 판결이 스스로 세운 법리로 증명함: bonus_notice, tax_accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "대표자에게 지급한 것으로 처분한 상여에 따른 소득에 대하여 원고에게 원천징수의무가 있다 하여 부과한 것인데" -/
  f1 : w.cause = some .bonusNotice
  /-- [s10] 원문: "본건 정리절차가 개시된 1977.4.29" -/
  f2 : w.commence = some 19770429
  /-- [s10] 원문: "소득금액 변동 통지서가 원고에게 송달된 것은 본건 정리절차가 개시된 1977.4.29 이후인 동년 8.16경이라는 것인바" -/
  f3 : ∃ d, w.causeOn = some d ∧ 19770429 < d

theorem holding (w : World) (hf : Findings w) : ¬ Rehab118 w := by
  obtain ⟨d, hd, hlt⟩ := hf.f3
  intro hb
  simp only [Rehab118, hf.f1, CauseBefore, hd, hf.f2] at hb
  rcases hb with h | ⟨h, _⟩
  · exact Nat.lt_asymm h hlt
  · exact Nat.lt_irrefl _ (h ▸ hlt)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .bonusNotice
    commence := some 19770429
    causeOn := some 19770816 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 81누6-2 — 보정용

법원의 결론: 실권되지 않았다
[s12] 원문: "위 법인세의 조세채권은 실권 소멸되었고, 따라서 실권 소멸된 후에 부과한 위 법인세의 과세처분은 위법한 것이라는 원고의 주장은 채용할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "위 법인세의 조세채권" -/
  f1 : w.tax = true
  /-- [s12] 원문: "심리기일(1978.6.1)이전인 1978.5.27 신고한 사실" -/
  f2 : w.filedOn = some 19780527
  /-- [s12] 원문: "정리계획안 심리기일(1978.6.1)" -/
  f3 : ∃ h, w.hearingEnd = some h ∧ 19780601 ≤ h

theorem holding (w : World) (hf : Findings w) : ¬ Forfeited w := by
  obtain ⟨h, hh, hle⟩ := hf.f3
  refine not_forfeited_of_present w (not_absent_of_tax_filed w hf.f1 ?_)
  simp only [NotFiled, hf.f2, hh]
  exact fun hn => hn (Or.inl (Nat.lt_of_lt_of_le (by decide) hle))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := true
    filedOn := some 19780527
    hearingEnd := some 19780601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RehabFiling.Cases.C81Nu6
