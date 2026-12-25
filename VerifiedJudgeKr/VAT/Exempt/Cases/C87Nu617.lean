import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1987-09-29 선고 87누617 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-09-29_87누617.md` (sha256 `b8d13032df003561…`).
원심: 서울고등법원 1987-05-26 선고 87구147, precedent-kr `세무/하급심/서울고등법원_1987-05-26_87구147.md` (sha256 `7dcb437fcf4d74f4…`).
문장 대장: `docs/vat26/ledger/87누617.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C87Nu617

namespace I1

/-!
## 쟁점 87누617-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s12] 원문: "판시한 것은 정당하고"

**미증명** (no_facts): 공급 시기(1983·1984년)와 독립된 자격은 원심 a19에 있다. 그래도 빠진 사실: 원고가 개인으로서 용역을 공급했다는 구절(당사자 표시의 이름만 있음)과 물적 설비를 쓰지 않았다는 구절.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "광고를 모집하고 광고료를 수금, 납부해 주는 등의 일을 하여 주고 그 대가로 같은 회사로부터 그 실적에 따라 약정비율에 따른 광고유치수수료를 그때 그때 지급받아 온" -/
  f1 : w.payPerResult = true
  /-- [s12] 원문: "광고를 모집" -/
  f2 : w.activity = .adSolicitation
  /-- [원심 서울고등법원 1987-05-26 선고 87구147 · a19] 원문: "1983년, 1984년에 서울시 산하 지하철공사의 광고업무를 대행하는"
  상급심이 수긍함: [s12] "판시한 것은 정당하고" -/
  f3 : ∃ d, w.supplyDate = some d ∧ d < 19910101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 1987-05-26 선고 87구147 · a19] 원문: "원고는 광고대행업자로서 사업자등록을 하고 독립된 자격으로"
  상급심이 수긍함: [s12] "판시한 것은 정당하고" -/
  a1 : w.independentCapacity

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.supplierForm = some .individual → w.usesPhysicalFacilities = false → Exempt w := by
  intro h1 h2
  have h : OccasionalService w := ⟨h1, ha.a1, hf.f1, h2, fun ⟨d, hd, hle⟩ => by
    obtain ⟨e, he, hlt⟩ := hf.f3
    rw [he] at hd
    cases hd
    exact absurd hlt (Nat.not_lt.mpr hle)⟩
  have hp : PersonalService w := by simp [PersonalService, h]
  simp [Exempt, MainExempt, hp]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payPerResult := true
    activity := .adSolicitation
    supplyDate := some 19830101
    independentCapacity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C87Nu617
