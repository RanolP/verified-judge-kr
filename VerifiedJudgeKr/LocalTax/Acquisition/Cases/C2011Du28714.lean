import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2015-01-15 선고 2011두28714 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-15_2011두28714.md` (sha256 `369c6aa2c05dc24d…`).
문장 대장: `docs/acq7/ledger/2011두28714.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2011Du28714

namespace I1

/-!
## 쟁점 2011두28714-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s11] 원문: "간주취득세 납세의무 성립 여부에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: trust_property
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 푸룸시티 주식회사(이하 ‘푸룸시티’라고 한다)의 과점주주가 될 당시" -/
  f1 : w.subject = .shares
  /-- [s11] 원문: "과점주주가 될 당시 푸룸시티가 케이비부동산신탁 주식회사(이하 ‘KB신탁’이라고 한다)에 신탁하여 KB신탁 앞으로 소유권이전등기가 경료되어 있던" -/
  f2 : w.corpPropertyInTrust
  /-- [s19] 원문: "2007. 6. 26." -/
  f3 : w.date = 20070626

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ¬ Liable w := by
  intro hs h
  simp only [Liable, hf.f1] at h
  obtain ⟨-, -, -, -, -, -, -, hc, -⟩ := h
  exact hs (hc.2.1 (by rw [hf.f3]; decide) hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    corpPropertyInTrust := True
    date := 20070626 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두28714-2 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s19] 원문: "간주취득세의 과세요건을 충족하지 못하였다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: rescission_reverts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 푸룸시티 주식회사(이하 ‘푸룸시티’라고 한다)의 과점주주가 될 당시" -/
  f1 : w.subject = .shares
  /-- [s17] 원문: "2007. 3. 23. 푸룸시티와 사이에 매매계약을 합의해제하고" -/
  f2 : w.corpRescindDay = some 20070323
  /-- [s17] 원문: "선이행된 위 소유권이전등기를 말소하기로 합의한 사실" -/
  f3 : w.corpReturnAgreed = some true
  /-- [s19] 원문: "원고가 푸룸시티의 발행주식을 모두 취득하여 과점주주가 된 2007. 6. 26." -/
  f4 : w.shareDay = some 20070626

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  intro h
  simp only [Liable, hf.f1] at h
  obtain ⟨-, -, -, -, -, -, -, hc, -⟩ := h
  exact hc.2.2 ⟨hf.f3, 20070323, 20070626, hf.f2, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    corpRescindDay := some 20070323
    corpReturnAgreed := some true
    shareDay := some 20070626 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C2011Du28714
