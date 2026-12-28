import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1997-05-23 선고 95누16066 (특례보충역편입취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-05-23_95누16066.md` (sha256 `92993476df1d28f6…`).
문장 대장: `docs/mil88/ledger/95누16066.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C95Nu16066

namespace I1

/-!
## 쟁점 95누16066-1 — 보정용

법원의 결론: 처분이 위법하다
[s11] 원문: "특례보충역편입처분취소처분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: deemed_permit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "귀국지연이라는 사유가 발생하지 아니한 이상 원고에 대한 특례보충역편입처분을 취소할 수 있는" -/
  f1 : w.basis = some .lateReturn
  /-- [s11] 원문: "1991. 10. 16. 미국 영주권을 취득하고 1년 이상 미국에서 거주하다가" -/
  f2 : w.residencyOn = some 19911016
  /-- [s11] 원문: "과태료납부통지서가 발부(1992. 12. 29.)" -/
  f3 : w.bondFineOn = some 19921229
  /-- [s11] 원문: "1993. 3. 5. 귀국하여" -/
  f4 : w.returnedOn = some 19930305
  /-- [s11] 원문: "국내에서 영주할 목적으로 1993. 3. 5. 귀국하여" -/
  f5 : w.returnedForGood = some true

theorem holding (w : World) (hf : Findings w) : ¬ CancelLawful w := by
  refine not_lawful_of_basis w ?_
  have hd : DeemedPermit w :=
    ⟨19911016, 19921229, 19930305, hf.f2, hf.f3, hf.f4, by decide, by decide, by decide, hf.f5⟩
  simp [BasisMet, hf.f1, hd]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .lateReturn
    residencyOn := some 19911016
    bondFineOn := some 19921229
    returnedOn := some 19930305
    returnedForGood := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C95Nu16066
