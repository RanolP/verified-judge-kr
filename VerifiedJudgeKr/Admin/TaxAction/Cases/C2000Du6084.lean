import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2002-03-29 선고 2000두6084 (부작위위법확인의소)

원문: precedent-kr `세무/대법원/대법원_2002-03-29_2000두6084.md` (sha256 `12f1d46e1ab22804…`).
문장 대장: `docs/adm19/ledger/2000두6084.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2000Du6084

namespace I1

/-!
## 쟁점 2000두6084-1 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s10] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: refusal_again, refusal_needs_application
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1999. 2. 22. 자 회신" -/
  f1 : w.act = some .refusalReply
  /-- [s9] 원문: "동일한 내용의 압류해제신청" -/
  f2 : w.request = some .seizureRelease
  /-- [s14] 원문: "원고와 소외인의 합유에 속하므로 합유지분권자 중 1인인 원고가 이를 이유로 구하는 이 사건 압류해제신청" -/
  f3 : w.claimsOwnership = some true
  /-- [s9] 원문: "1998. 6. 18. 피고로부터 압류해제 거부처분을 받은 바 있는 원고가 1999. 2. 19. 동일한 내용의 압류해제신청을 한 것" -/
  f4 : w.newApplication = some true
  /-- [s9] 원문: "압류해제가 불가능함이 이미 통보한 바와 같다" -/
  f5 : w.refused = some true

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .seizureRelease hf.f1 hf.f2 hf.f3 hf.f4 hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .refusalReply
    request := some .seizureRelease
    claimsOwnership := some true
    newApplication := some true
    refused := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2000Du6084
