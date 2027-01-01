import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2002-11-08 선고 2001두7695 (재직기간합산신청서반려통보취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-11-08_2001두7695.md` (sha256 `1e9ebb31ff6c2d28…`).
문장 대장: `docs/opens65/ledger/2001두7695.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2001Du7695

namespace I1

/-!
## 쟁점 2001두7695-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s18] 원문: "원고의 재직기간 합산신청은 그 신청기간을 도과한 것으로서 받아들일 수 없고"

이 판결이 스스로 세운 법리로 증명함: cancel_notice_no_restart
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "최초 채용일인 1978. 1. 1.부터 형 확정일 전인 1983. 3. 7.까지 5년 3개월의 재직기간(이하 '제1기간'이라 한다)" -/
  f1 : w.service = some .prior
  /-- [s14] 원문: "원고는 2000. 3. 14. 피고에게 제1, 2기간을 합한 7년 10개월의 기간에 해당하는 퇴직급여액을 반환하겠다면서 이 기간을 재직기간에 합산하여 줄 것을 신청하였으나" -/
  f2 : w.appliedOn = some 20000314
  /-- [s11] 원문: "1988. 7. 1. 다시 전문직공무원(국가공무원법의 개정에 따라 '계약직공무원'으로 그 명칭이 변경되었다)으로 임용된" -/
  f3 : w.rehiredOn = some 19880701

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  simp only [Counted, hf.f1]
  rintro ⟨⟨_, ⟨_, a, ha, h⟩ | ⟨_, a, ha, h, _⟩⟩, _⟩
  · rw [hf.f2] at ha
    cases ha
    simp [hf.f3] at h
  · rw [hf.f2] at ha
    cases ha
    exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .prior
    appliedOn := some 20000314
    rehiredOn := some 19880701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두7695-2 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s24] 원문: "그 기간이 도과된 이후에 사병복무기간만을 따로 떼어내어 재직기간 합산신청을 할 수는 없다고 판단하였는바, 이러한 원심의 판단은 위에서 설시한 법리에 따른 것으로 옳고"

이 판결이 스스로 세운 법리로 증명함: cancel_notice_no_restart, conscript_in_prior
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1965. 11. 16.부터 1968. 6. 1.까지 2년 7개월의 사병복무기간(이하 '제2기간'이라 한다)" -/
  f1 : w.service = some .conscript
  /-- [s14] 원문: "원고는 2000. 3. 14. 피고에게 제1, 2기간을 합한 7년 10개월의 기간에 해당하는 퇴직급여액을 반환하겠다면서 이 기간을 재직기간에 합산하여 줄 것을 신청하였으나" -/
  f2 : w.appliedOn = some 20000314
  /-- [s11] 원문: "1988. 7. 1. 다시 전문직공무원(국가공무원법의 개정에 따라 '계약직공무원'으로 그 명칭이 변경되었다)으로 임용된" -/
  f3 : w.rehiredOn = some 19880701
  /-- [s13] 원문: "5년 3개월의 재직기간(이하 '제1기간'이라 한다)에 1965. 11. 16.부터 1968. 6. 1.까지 2년 7개월의 사병복무기간(이하 '제2기간'이라 한다)을 산입한 합계 7년 10개월의 재직기간에 해당하는 특례법 제5조에서 정한 시효소멸된 퇴직급여" -/
  f4 : w.conscriptInPrior = some true

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  simp only [Counted, ConscriptCounted, hf.f1, hf.f4, if_true]
  rintro ⟨⟨_, ⟨_, a, ha, h⟩ | ⟨_, a, ha, h, _⟩⟩, _⟩
  · rw [hf.f2] at ha
    cases ha
    simp [hf.f3] at h
  · rw [hf.f2] at ha
    cases ha
    exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .conscript
    appliedOn := some 20000314
    rehiredOn := some 19880701
    conscriptInPrior := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2001Du7695
