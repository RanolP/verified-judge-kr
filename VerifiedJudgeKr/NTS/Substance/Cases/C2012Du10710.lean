import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2014-09-04 선고 2012두10710 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-09-04_2012두10710.md` (sha256 `11c409158dd66339…`).
문장 대장: `docs/nts14/ledger/2012두10710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2012Du10710

namespace I1

/-!
## 쟁점 2012두10710-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s13] 원문: "원고들은 양도소득세의 납세의무자가 될 수 없다"

이 판결이 스스로 세운 법리로 증명함: litigation_recovery, trustee_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "친언니인 소외 3에게 이 사건 토지 17필지를 명의신탁하면서" -/
  f1 : w.nameAgreement = true
  /-- [s9] 원문: "원고들의 위임이나 승낙 없이 임의로" -/
  f2 : w.disposedWithoutConsent = true
  /-- [s12] 원문: "원고들이 제기한 소송절차에서 상당한 시간이 경과한 후에 조정 성립에 따라 양도대가 상당액을 지급한" -/
  f3 : w.recoveredByLitigation = true
  /-- [s9] 원문: "원고들에게 양도소득세를 부과한 이 사건 처분" -/
  f4 : w.taxed = some .behind
  /-- [s8] 원문: "2009. 10. 8. 그 항소심에서 원고들이 소외 3과 그 남편 소외 4로부터 그들이 원고들 대신 지출한 비용 등을 제외한 나머지 400,000,00원을 지급받기로 하는 조정이 성립된" -/
  f5 : w.settlementDate = some 20091008

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "상당한 시간이 경과한 후에" -/
  a1 : w.recoveryTookLong

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.special ≠ some true → TrusterNotTransferor w := by
  exact fun _ => ⟨hf.f1, hf.f2, hf.f3, ha.a1, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nameAgreement := true,
    disposedWithoutConsent := true,
    recoveredByLitigation := true,
    recoveryTookLong := True,
    taxed := some .behind,
    settlementDate := some 20091008 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2012Du10710
