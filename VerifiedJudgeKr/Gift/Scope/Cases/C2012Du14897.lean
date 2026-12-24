import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2014-04-24 선고 2012두14897 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-24_2012두14897.md` (sha256 `3c103141f4babffd…`).
문장 대장: `docs/gift2/ledger/2012두14897.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2012Du14897

namespace I1

/-!
## 쟁점 2012두14897-1 — 보정용

법원의 결론: 과세할 수 없다
[s10] 원문: "원심의 이러한 판단은 조세법규의 해석에 관한 앞서 본 법리에 부합할 뿐만 아니라"

이 판결이 스스로 세운 법리로 증명함: unincorporated
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고와 같이 법인으로 보는 단체에 해당하지 않는 법인격이 없는 사단·재단 기타 단체" -/
  f1 : w.recipient = .otherBody
  /-- [s10] 원문: "그 법 시행 후 증여받는 분부터 이를 적용하도록 규정하여 이 사건 처분에 관하여는 적용할 수 없는" -/
  f2 : w.taxDate < 20140101
  /-- [s9] 원문: "이 사건 처분 당시에 시행되고 있던 개정된 법 제4조 제7항에 의하면" -/
  f3 : 20040101 ≤ w.taxDate

theorem holding (w : World) (hf : Findings w) : NotChargeable w := by
  exact Or.inl ⟨hf.f1, hf.f3, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := .otherBody, taxDate := 20100101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2012Du14897
