import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1993-05-11 선고 92누10210 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-11_92누10210.md` (sha256 `c1d73aaa90139fcb…`).
문장 대장: `docs/nts39/ledger/92누10210.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C92Nu10210

namespace I1

/-!
## 쟁점 92누10210-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s8] 원문: "과점주주라고 본 원심의 인정판단은 원심판결이 설시한 증거관계에 비추어 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 판결문은 '원고가 세홍연마의 과점주주라고 본 원심의 인정판단은 정당하다'고만 했다. 원고와 특수관계인의 주식 보유(지분율), 특수관계의 내용, 제2차 납세의무 납부고지일(조문 버전)을 말하는 구절이 없어 Majority w와 Pre1993 w를 끌어낼 수 없다. '과점주주' 판단 자체를 전제로 받는 것은 결론을 되풀이하는 순환이라 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s8] 원문: "원고가 소외 세홍연마공업주식회사(이 뒤에는 “세홍연마”라고 약칭한다)의 국세기본법 제39조 제2호 및 같은법시행령 제20조 소정의 과점주주" -/
  f2 : w.role = .shareholder

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EligibleRole w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 92누10210-3 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s13] 원문: "따라서 세홍연마의 과점주주인 원고가 위 국세나 가산금에 대하여 제2차 납세의무를 질 여지도 없는 것이다"

이 판결이 스스로 세운 법리로 증명함: already_imposed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 부가가치세나 이에 관한 가산금에 대하여는" -/
  f1 : w.taxKind = .officialAssessed ∨ w.taxKind = .surcharge
  /-- [s13] 원문: "1988년도 제2기분 부가가치세는 1989.2.16.이후에 납부고지된 것임이 분명하므로" -/
  f2 : ∃ d, w.assessDate = some d ∧ 19890216 ≤ d
  /-- [s13] 원문: "원심이 피고가 주장하는 대로 사실을 확정한 바와 같이 세홍연마가 1989.1.경에 청우연마로부터 사업을 양수하였다면" -/
  f3 : w.transferDate < 19890201

theorem holding (w : World) (hf : Findings w) : ¬ LiableVia41 w := by
  refine fun hv => not_liable41_of_not_timing w ?_ hv.1
  obtain ⟨a, ha, hge⟩ := hf.f2
  have hlt : w.transferDate < a := Nat.lt_of_lt_of_le hf.f3 (Nat.le_trans (by decide) hge)
  rintro (⟨_, d, hd, hle⟩ | ⟨_, hfx⟩)
  · rw [ha] at hd; cases hd
    exact absurd hle (Nat.not_le.mpr hlt)
  · rcases hf.f1 with hk | hk <;> simp only [FixedBy, hk] at hfx
    · obtain ⟨d, hd, hle⟩ := hfx
      rw [ha] at hd; cases hd
      exact absurd hle (Nat.not_le.mpr hlt)
    · obtain ⟨d, _, hd, hle⟩ := hfx
      exact absurd (Nat.lt_trans (Nat.lt_of_le_of_lt (hle a ha) hd) hlt) (Nat.lt_irrefl _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxKind := .officialAssessed
    assessDate := some 19890216
    transferDate := 19890131 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.SecondaryLiability.Cases.C92Nu10210
