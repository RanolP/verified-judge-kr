import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2014-09-04 선고 2013다204140 (회원보증금반환채무부존재확인·회원보증금반환)

원문: precedent-kr `민사/대법원/대법원_2014-09-04_2013다204140_204157.md` (sha256 `83ce27192797ec5a…`).
문장 대장: `docs/rehab152/ledger/2013다204140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2013Da204140

namespace I1

/-!
## 쟁점 2013다204140-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s27] 원문: "이 사건 제101 내지 212 회원권에 기한 회원보증금 반환청구권은 원고에 대한 정리절차 개시 전의 원인에 기한 것으로서 정리채권에 해당할 뿐 회사정리법 제208조 제7호 또는 같은 법 제208조 제5호가 정한 공익채권에 해당되지 않는다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: trivial_remainder
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1998. 9. 10. 서울지방법원 98파4485호로 회사정리절차가 개시되었다" -/
  f1 : w.act = .cra ∧ w.commence = some 19980910
  /-- [s24] 원문: "위 각 회원권에 관한 회원권계약" -/
  f2 : w.cause = some .contract
  /-- [s18] 원문: "원고의 회사정리절차개시 전에 회원보증금 1,000원만 각 미납된 상태였는데" -/
  f3 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.causeOn = none
  /-- [s24] 원문: "미납된 각 회원보증금 1,000원은 위 각 회원권의 회원보증금 3,200,000원 내지 125,000,000원의" -/
  f5 : ∃ t, w.openState = some (.remainder 1000 t) ∧ 3200000 ≤ t

theorem holding (w : World) (hf : Findings w) : Rehab118 w ∧ ¬ Bilateral w := by
  refine ⟨by simp [Rehab118, CauseBefore, hf.f2, hf.f4, hf.f3], ?_⟩
  obtain ⟨t, ht, hle⟩ := hf.f5
  rintro ⟨_, hb, _⟩
  simp only [BothOpen, ht] at hb
  exact absurd hb.1 (by omega)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19980910
    cause := some .contract
    causeBefore := some true
    openState := some (.remainder 1000 3200000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2013Da204140
