import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2011-04-14 선고 2008두22280 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-14_2008두22280.md` (sha256 `91b93924e84b4ebc…`).
문장 대장: `docs/nts22/ledger/2008두22280.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2008Du22280

namespace I1

/-!
## 쟁점 2008두22280-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s12] 원문: "이와 같은 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: closed_original, local_applies
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "취득세 및 그에 관한 농어촌특별세를 신고·납부" -/
  f1 : w.originalForm = some .localSelfPayment
  /-- [s11] 원문: "당초처분일인 2004. 7. 31." -/
  f2 : w.originalOn = some 20040731
  /-- [s11] 원문: "2005. 6. 10. 피고의 증액경정처분이 있었음" -/
  f3 : w.increaseOn = some 20050610
  /-- [s11] 원문: "90일 이내에 소송을 제기하거나 또는 지방세법상 이의신청, 심사청구 등의 절차를 거치지 않음" -/
  f4 : w.appealedOriginal = some false

theorem holding (w : World) (hf : Findings w) : OriginalClosed w := by
  exact OriginalClosed.localPaid 20040731 20050610 hf.f1 hf.f4 hf.f2 hf.f3 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    originalForm := some .localSelfPayment
    originalOn := some 20040731
    increaseOn := some 20050610
    appealedOriginal := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2008Du22280
