import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1999-11-26 선고 98두7084 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-11-26_98두7084.md` (sha256 `be0d1f97b5edbe19…`).
문장 대장: `docs/nts14/ledger/98두7084.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C98Du7084

namespace I1

/-!
## 쟁점 98두7084-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s10] 원문: "위법이 있고"

이 판결이 스스로 세운 법리로 증명함: trustee_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "명의신탁하여" -/
  f1 : w.nameAgreement
  /-- [s9] 원문: "임의로 처분한 불법행위" -/
  f2 : w.disposedWithoutConsent
  /-- [s9] 원문: "채권가압류, 손해배상청구소송 및 강제집행 등 강제적인 방법" -/
  f3 : w.recoveredByLitigation = true
  /-- [s8] 원문: "1991. 10. 30." -/
  f4 : w.date = some 19911030
  /-- [s10] 원문: "원고가 그 양도소득세의 납세의무자라고 판단한 원심" -/
  f5 : w.taxed = some .behind
  /-- [s8] 원문: "1994. 1. 18. 강제경매절차상 허위 채권자들에게 배당된 1,706,836,500원을 출급" -/
  f6 : w.recoveryDate = some 19940118

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "경락대금 완납일로부터 2년 이상이 경과한 뒤에야 그 일부를 수령하게 된" -/
  a1 : w.recoveryTookLong

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.special ≠ some true → TrusterNotTransferor w := by
  exact fun _ => ⟨hf.f1, hf.f2, hf.f3, ha.a1, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nameAgreement := True,
    disposedWithoutConsent := True,
    recoveredByLitigation := true,
    recoveryTookLong := True,
    date := some 19911030,
    taxed := some .behind,
    recoveryDate := some 19940118 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C98Du7084
