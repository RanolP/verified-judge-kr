import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2014-05-16 선고 2011두11099 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-05-16_2011두11099.md` (sha256 `d2ade1930aa4f354…`).
문장 대장: `docs/gift45/ledger/2011두11099.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2011Du11099

namespace I1

/-!
## 쟁점 2011두11099-1 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s14] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: statement_only_without_register
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항, 제3항" -/
  f1 : w.lawBefore = some 9916
  /-- [s12] 원문: "주식등변동상황명세서에 원고들이 이 사건 주식의 소유자로 기재되어 있다고 하더라도, 소외 회사가 작성한 주주명부에 원고들 앞으로 이 사건 주식에 관한 명의개서가 이루어지지 아니한" -/
  f2 : w.record = .changeStatement
  /-- [s12] 원문: "소외 회사가 작성한 주주명부" -/
  f3 : w.registerExists = some true

theorem holding (w : World) (hf : Findings w) : ¬ Deemed w := by
  apply not_deemed_of_not_recorded
  · simp [Recorded, StatementCounts, hf.f2, hf.f3]
  · simp [hf.f2]
  · simp [Lacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    record := .changeStatement
    registerExists := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2011Du11099
