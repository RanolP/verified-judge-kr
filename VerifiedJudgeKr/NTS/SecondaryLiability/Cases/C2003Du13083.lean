import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2005-04-15 선고 2003두13083 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-04-15_2003두13083.md` (sha256 `72634017b8e3307c…`).
문장 대장: `docs/nts39/ledger/2003두13083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2003Du13083

namespace I1

/-!
## 쟁점 2003두13083-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: law_at_accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "개정 국세기본법의 시행일인 1999. 1. 1. 이후에 성립한 것이고" -/
  f1 : w.lawBefore = none
  /-- [s8] 원문: "소외 회사의 위 부가가치세 납세의무의 납부기한은 피고가 1999. 3. 15.경 납세고지서에 의하여 지정한 납기일인 1999. 3. 31.이라고 할 것이므로" -/
  f2 : w.primaryDue = 19990331

theorem holding (w : World) (hf : Findings w) : CapLaw w := by
  simp [CapLaw, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    primaryDue := 19990331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2003Du13083
