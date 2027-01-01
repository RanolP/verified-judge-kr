import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2021-06-24 선고 2015두48976 (육아휴직급여차액지급신청반려처분취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2021-06-24_2015두48976.md` (sha256 `22191914b5b4f23a…`).
문장 대장: `docs/empins70/ledger/2015두48976.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2015Du48976

namespace I1

/-!
## 쟁점 2015두48976-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s23] 원문: "육아휴직급여가 모두 지급되었다고 본 이 사건 처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: part_diff, part_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 기간 중 6회에 걸쳐 육아휴직급여를 분할 지급받은 사실" -/
  f1 : w.program = .childcare
  /-- [s13] 원문: "원고는 2010. 9. 14.부터 2011. 9. 13.까지 육아휴직을 허용받아 실시하면서" -/
  f2 : w.claimedLeave = some (20100914, 20110913)
  /-- [s13] 원문: "그 기간 중 6회에 걸쳐 육아휴직급여를 분할 지급받은 사실" -/
  f3 : w.partPaidBefore = some true
  /-- [s13] 원문: "2014. 1. 3. 피고에게" -/
  f4 : w.benefitClaimOn = some 20140103

theorem holding (w : World) (hf : Findings w) : SavedByPartClaim w := by
  exact ⟨hf.f3, _, _, _, hf.f2, rfl, hf.f4, by unfold ByMonths; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    claimedLeave := some (20100914, 20110913)
    partPaidBefore := some true
    benefitClaimOn := some 20140103 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2015Du48976
