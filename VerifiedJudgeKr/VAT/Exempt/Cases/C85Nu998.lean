import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1987-08-18 선고 85누998 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-08-18_85누998.md` (sha256 `8e29339420630de1…`).
문장 대장: `docs/vat26/ledger/85누998.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C85Nu998

namespace I1

/-!
## 쟁점 85누998-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s16] 원문: "위 용역의 공급은 부가가치세의 과세대상이 아니라 할 것이므로"

**미증명** (rule_gap): '고도의 과학기술을 응용한' 기술용역인지가 곧 다툼인데, 검사 내용 사실에서 그것을 끌어내는 기준이 없다. 그 판단 하나를 받으면 결론과 같다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 시험편 3개를 제작하고, 원고소속 기술자들과 공동으로 직접 원자로배관 및 용기부위에 초음파를 발사하여" -/
  f1 : w.activity = .facilityInspection
  /-- [s9] 원문: "1983.9.23 미화 241,892불" -/
  f2 : ∃ d, w.supplyDate = some d ∧ d < 19990101
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.serviceStartDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.highTechApplied → Exempt w := by
  intro h
  have ht : TechServiceExempt w := ⟨hf.f1, h, by simpa [StartDate, hf.f3] using hf.f2⟩
  simp [Exempt, MainExempt, ht]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .facilityInspection
    supplyDate := some 19830923 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C85Nu998
