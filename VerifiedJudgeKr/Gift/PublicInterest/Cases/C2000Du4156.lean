import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2001-06-29 선고 2000두4156 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-29_2000두4156.md` (sha256 `8ab8217d964095d9…`).
문장 대장: `docs/gift48/ledger/2000두4156.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2000Du4156

namespace I1

/-!
## 쟁점 2000두4156-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s22] 원문: "상속세과세가액에 산입되지 않는다"

이 판결이 스스로 세운 법리로 증명함: actual_performance, pledge_by_heir
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "1995. 4. 23. 사망" -/
  f1 : w.inheritanceDate = some 19950423
  /-- [s19] 원문: "소외 교회에 2억 원을 증여하기로 약정" -/
  f2 : w.decedentPledged = true
  /-- [s21] 원문: "1996. 2. 23. 위 교회에 2억 원을 지급" -/
  f3 : w.performed = some true
  /-- [s17] 원문: "대한예수교장로회성공교회" -/
  f4 : w.recipient = some .religious

theorem holding (w : World) (hf : Findings w) : OldDecedentRoute w := by
  exact ⟨⟨_, hf.f1, by decide⟩, hf.f2, Or.inl hf.f3, Or.inl hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inheritanceDate := some 19950423
    decedentPledged := true
    performed := some true
    recipient := some .religious }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2000Du4156
