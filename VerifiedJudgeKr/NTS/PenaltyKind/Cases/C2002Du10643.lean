import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2004-02-26 선고 2002두10643 (가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-26_2002두10643.md` (sha256 `9adc1224f549a970…`).
문장 대장: `docs/nts47/ledger/2002두10643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2002Du10643

namespace I1

/-!
## 쟁점 2002두10643-1 — 보정용

법원의 결론: 적법
[s8] 원문: "과소신고가산세를 부과한 이 사건 처분이 정당하다고 한 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: lawIgnorance, omittedDeemedDividend
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "과소신고가산세를 부과한 이 사건 처분" -/
  f1 : w.kind = some .underReport
  /-- [s8] 원문: "간접외국납부세액의 공제에 따른 감액경정을 하는 과정에서" -/
  f3 : w.indirectCreditGranted = some true
  /-- [s11] 원문: "그 납부세액을 과세표준금액에 산입하지 아니한 채 과세표준을 신고한 것" -/
  f4 : w.indirectCreditLeftOut = some true
  /-- [s11] 원문: "원고가 법인세법 등 관련 법령을 잘 알지 못하여" -/
  f5 : w.cause = some .unawareOfLaw

theorem holding (w : World) (hf : Findings w) : Upheld w := by
  refine ⟨?_, fun h => h.2 hf.f5⟩
  simp [Imposable, hf.f1, UnderBreach, IndirectCreditOmitted, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    indirectCreditGranted := some true
    indirectCreditLeftOut := some true
    cause := some .unawareOfLaw }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C2002Du10643
