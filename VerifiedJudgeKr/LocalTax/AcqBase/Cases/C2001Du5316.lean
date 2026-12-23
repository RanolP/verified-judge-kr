import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2001-11-09 선고 2001두5316 (취득세등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-09_2001두5316.md` (sha256 `685637e3ba854f68…`).
문장 대장: `docs/acq10/ledger/2001두5316.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2001Du5316

namespace I1

/-!
## 쟁점 2001두5316-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s9] 원문: "직전 연도인 1998년의 개별공시지가를 적용한 이 사건 과세처분을 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: notice_at_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "이 사건 토지를 취득 또는 등기한 직후인 1999. 6. 30.에 당해 연도의 개별공시지가가 전년도의 개별공시지가 보다 낮게 결정·고시되었다고 하더라도 직전 연도인 1998년의 개별공시지가" -/
  f3 : 19990101 ≤ w.acqDate ∧ w.acqDate < 19990630
  /-- [s9] 원문: "1999. 6. 30.에 당해 연도의 개별공시지가가 전년도의 개별공시지가 보다 낮게 결정·고시되었다" -/
  f4 : w.thisYearNotice = some 19990630
  /-- [s9] 원문: "직전 연도인 1998년의 개별공시지가를 적용한 이 사건 과세처분" -/
  f5 : w.usedPriorYear = some true ∧ w.basis = some .standard

theorem holding (w : World) (hf : Findings w) : StdYearOk w := by
  refine ⟨?_, hf.f5.2, 19990630, hf.f4, Or.inl ⟨hf.f3.2, hf.f5.1⟩⟩
  simp only [decOn, hf.f2]
  exact Nat.le_trans (by decide) hf.f3.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19990615
    thisYearNotice := some 19990630
    usedPriorYear := some true
    basis := some .standard }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2001Du5316
