import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1986-09-23 선고 85누757 (부가가치세부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_85누757.md` (sha256 `7ee89cc18d5fe7b5…`).
문장 대장: `docs/vat26/ledger/85누757.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C85Nu757

namespace I3

/-!
## 쟁점 85누757-3 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s18] 원문: "부가가치세의 과세대상이라고 할 것"

이 판결이 스스로 세운 법리로 증명함: phoneCallOnly
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고가 공급한 이 사건 공중전화의 관리용역" -/
  f1 : w.activity = .publicPhoneMaintenance
  /-- [s17] 원문: "공중전화용역의 공급자인 체신부가 그 공급을 위한 전단계에서 제3자로부터 공급받는 공중전화의 관리용역" -/
  f2 : w.suppliesMain = false

theorem holding (w : World) (hf : Findings w) : ¬ PublicPhoneExempt w ∧ ¬ Incidental w := by
  simp [PublicPhoneExempt, Incidental, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .publicPhoneMaintenance }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Exempt.Cases.C85Nu757
