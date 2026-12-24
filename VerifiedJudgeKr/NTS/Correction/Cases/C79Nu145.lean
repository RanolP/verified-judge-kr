import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1980-01-29 선고 79누145 (과세표준액변경)

원문: precedent-kr `세무/대법원/대법원_1980-01-29_79누145.md` (sha256 `002f3644939336d4…`).
문장 대장: `docs/nts22/ledger/79누145.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C79Nu145

namespace I1

/-!
## 쟁점 79누145-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 받아들인다
[s26] 원문: "원고가 60일 내의 적법한 전심절차를 거치지 아니하였다고도 볼 수 없다고 할 것인즉"

이 판결이 스스로 세운 법리로 증명함: assessed_business_tax
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1976년도 1기분 개인영업세" -/
  f1 : w.tax = some .business
  /-- [s26] 원문: "피고의 결정처분은 1977.3.15 있었고" -/
  f2 : w.decidedOn = some 19770315
  /-- [s26] 원문: "이의신청은 1977.5.9 있었으니" -/
  f3 : w.objectedOn = some 19770509

theorem holding (w : World) (hf : Findings w) : AssessmentChallengeTimely w := by
  exact ⟨hf.f1, 19770315, 19770509, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .business
    decidedOn := some 19770315
    objectedOn := some 19770509 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C79Nu145
