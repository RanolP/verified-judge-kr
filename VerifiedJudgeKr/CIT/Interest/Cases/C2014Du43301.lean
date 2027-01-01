import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2017-08-29 선고 2014두43301 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-08-29_2014두43301.md` (sha256 `c3501c35fe03341f…`).
문장 대장: `docs/cit28/ledger/2014두43301.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2014Du43301

namespace I2

/-!
## 쟁점 2014두43301-2 — 검증용(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s35] 원문: "비업무용 부동산에 관한 규정이 적용될 수는 없다"

이 판결이 스스로 세운 법리로 증명함: officer_housing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "대주주이자 고문으로 재직 중인 소외인에게 처음 약 18개월 동안은 무상으로, 그 이후로는 저가의 임료를 받고 이 사건 부동산을 그의 질병 요양을 위하여 일시적인 주거지로 제공하였다" -/
  f1 : w.officerHousing = true
  /-- [s29] 원문: "2007 내지 2010 사업연도" -/
  f2 : w.fiscalYear = some 2010

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.2.2.2.2.2.1 ⟨hf.f1, 2010, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    officerHousing := true
    fiscalYear := some 2010 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C2014Du43301
