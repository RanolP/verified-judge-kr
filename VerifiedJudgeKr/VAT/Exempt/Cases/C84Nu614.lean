import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1985-11-12 선고 84누614 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-12_84누614.md` (sha256 `64326596416daf98…`).
문장 대장: `docs/vat26/ledger/84누614.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C84Nu614

namespace I1

/-!
## 쟁점 84누614-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s32] 원문: "법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: phoneCallOnly
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 무인전화기의 순회, 점검, 요금의 집금, 전화기와 통화실의 설치, 유지, 보수등 관리용역업무를 수행하고" -/
  f1 : w.activity = .publicPhoneMaintenance
  /-- [s17] 원문: "체신관서가 공중전화의 이용자에게 공급하는 통화용역" -/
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

end I1

end VJK.VAT.Exempt.Cases.C84Nu614
