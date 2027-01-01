import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1983-06-28 선고 82누312 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-06-28_82누312.md` (sha256 `2e040a48a65e7efb…`).
문장 대장: `docs/vat26/ledger/82누312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C82Nu312

namespace I1

/-!
## 쟁점 82누312-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s11] 원문: "원고의 이 용역이 위의 부가가치세 면세대상이 되는 순수한 노동용역이라고 할 수 없음이 명백하다"

이 판결이 스스로 세운 법리로 증명함: pureLabor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 이 약정에 따라 자기의 계산과 책임아래 양수시설을 갖추어" -/
  f1 : w.usesPhysicalFacilities = true
  /-- [s11] 원문: "1977년부터 1980년까지 농업용수를 공급하고 그 대가를 받었다고" -/
  f2 : w.activity = .irrigation

theorem holding (w : World) (hf : Findings w) : ¬ PersonalService w := by
  simp [PersonalService, OccasionalService, PerformancePayService, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usesPhysicalFacilities := true
    activity := .irrigation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C82Nu312
