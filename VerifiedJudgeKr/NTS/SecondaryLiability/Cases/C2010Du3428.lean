import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2011-12-08 선고 2010두3428 (제2차납세의무자지정처분무효확인)

원문: precedent-kr `세무/대법원/대법원_2011-12-08_2010두3428.md` (sha256 `f7873f4a0cbdcbcd…`).
문장 대장: `docs/nts39/ledger/2010두3428.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2010Du3428

namespace I1

/-!
## 쟁점 2010두3428-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s12] 원문: "원고는 이 사건 부가가치세에 대하여 제2차 납세의무를 부담한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: fixed_by_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(2010. 1. 1. 법률 제9911호로 개정되기 전의 것) 제22조, 제41조 제1항" -/
  f1 : w.lawBefore = some 9911
  /-- [m1] 원문: "구 국세기본법 시행령(2007. 12. 31. 대통령령 제20516호로 개정되기 전의 것) 제10조의2 제1호, 제22조" -/
  f2 : w.decreeBefore = some 20516
  /-- [s12] 원문: "원고는 2007. 11. 15. 주식회사 프리머스화정(이하 ‘프리머스’라 한다)으로부터 고양시 덕양구 화정동 966-1에 있는 씨네플러스 영화관 운영사업(이하 ‘이 사건 사업’이라 한다)에 관한 권리와 의무를 포괄하여 양수한 사실" -/
  f3 : w.transferDate = 20071115
  /-- [s12] 원문: "부가가치세 32,634,150원(이하 ‘이 사건 부가가치세’라 한다)을 예정신고" -/
  f4 : w.taxKind = .selfReturned
  /-- [s12] 원문: "프리머스가 2007. 10. 24. 이 사건 사업에 관하여 2007년 제2기 예정신고" -/
  f5 : w.returnDate = some 20071024

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "씨네플러스 영화관 운영사업(이하 ‘이 사건 사업’이라 한다)에 관한 권리와 의무를 포괄하여 양수한 사실" -/
  a1 : w.comprehensive
  /-- [s12] 원문: "이 사건 사업에 관하여 2007년 제2기 예정신고기간(2007. 7. 1.부터 9. 30.까지)의 부가가치세" -/
  a2 : w.taxOfBusiness

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Scope41 w := by
  refine ⟨⟨ha.a1, Or.inl ?_⟩, ha.a2, Or.inr ⟨?_, ?_⟩⟩
  · simp [Decree2019Off, hf.f2]
  · simp [Post1993, hf.f1]
  · simp only [FixedBy, hf.f4]
    exact ⟨20071024, hf.f5, by simp [hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9911
    decreeBefore := some 20516
    transferDate := 20071115
    taxKind := .selfReturned
    returnDate := some 20071024
    comprehensive := True
    taxOfBusiness := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두3428-2 — 보정용

법원의 결론: 제2차 납세의무를 지지 않는다
[s17] 원문: "원고로서는 이 사건 가산세 및 가산금과 중가산금에 대하여 제2차 납세의무를 부담하지 않고"

이 판결이 스스로 세운 법리로 증명함: penalty_by_assessment, surcharge_automatic
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(2010. 1. 1. 법률 제9911호로 개정되기 전의 것) 제22조, 제41조 제1항" -/
  f1 : w.lawBefore = some 9911
  /-- [s17] 원문: "2007. 11. 15. 이 사건 사업을 양수한 원고" -/
  f2 : w.transferDate = 20071115
  /-- [s17] 원문: "이 사건 가산세 및 가산금과 중가산금에 대하여" -/
  f3 : w.taxKind = .penaltyTax ∨ w.taxKind = .surcharge
  /-- [s17] 원문: "이 사건 가산세에 대한 부과처분이 이루어진 2007. 12. 5." -/
  f4 : w.taxKind = .penaltyTax → w.assessDate = some 20071205
  /-- [s17] 원문: "이 사건 가산금 및 중가산금은 위 납부고지에서 정한 납부기한인 2007. 12. 31." -/
  f5 : w.taxKind = .surcharge → w.dueDate = some 20071231

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  apply not_liable41_of_not_timing
  intro h
  rcases h with ⟨hp, _⟩ | ⟨_, hfx⟩
  · simp [Pre1993, hf.f1] at hp
  · rcases hf.f3 with hk | hk
    · simp only [FixedBy, hk, hf.f4 hk, hf.f2] at hfx
      obtain ⟨d, hd, hle⟩ := hfx
      simp at hd
      subst hd
      simp at hle
    · simp only [FixedBy, hk, hf.f5 hk, hf.f2] at hfx
      obtain ⟨d, hd, hle⟩ := hfx
      simp at hd
      subst hd
      simp at hle

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9911
    transferDate := 20071115
    taxKind := .penaltyTax
    assessDate := some 20071205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C2010Du3428
