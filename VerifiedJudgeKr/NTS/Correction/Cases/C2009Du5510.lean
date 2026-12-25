import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2012-04-13 선고 2009두5510 (소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-04-13_2009두5510.md` (sha256 `222ecb4c30d59a10…`).
문장 대장: `docs/nts22/ledger/2009두5510.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2009Du5510

namespace I1

/-!
## 쟁점 2009두5510-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s10] 원문: "원고는 이 사건 소득금액변동통지의 취소를 구할 이익이 없고"

이 판결이 스스로 세운 법리로 증명함: reduced_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "6,512,792,610원을 익금산입하고 이를 당시 대표이사 소외인에 대한 상여로 소득처분" -/
  f1 : w.selfDisposed = some 6512792610
  /-- [s9] 원문: "5,408,417,702원을 차감하고" -/
  f2 : w.removedAmount = some 5408417702
  /-- [s9] 원문: "32,451,611원을 가산한" -/
  f3 : w.addedAmount = some 32451611

theorem holding (w : World) (hf : Findings w) : NoInterestInReducedNotice w := by
  exact ⟨6512792610, 5408417702, 32451611, hf.f1, hf.f2, hf.f3, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    selfDisposed := some 6512792610
    removedAmount := some 5408417702
    addedAmount := some 32451611 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2009Du5510
