import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1984-06-26 선고 84누100 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-26_84누100.md` (sha256 `edda1bda63f2bd2c…`).
문장 대장: `docs/vat26/ledger/84누100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C84Nu100

namespace I1

/-!
## 쟁점 84누100-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s16] 원문: "원심조치는 정당하다 할 것이고"

**미증명** (rule_gap): 공익을 목적으로 하는 단체인지가 평가 요소인데, 그 말을 직접 하는 구절은 '…이라는 공익을 목적으로 하는 단체가 … 면세대상'이라는 결론 문장뿐이다. 정관의 사업목적 사실(회원조합의 이익증진 포함)에서 공익 여부를 정하는 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "농수산부장관의 허가를 얻어 1978.5.13 설립등기를 마친" -/
  f1 : w.authorityApproved = true
  /-- [s12] 원문: "환지 조사, 측량, 설계, 공사감독업무 등의 대행, 정부 또는 회원조합이 위탁하는 사업 등의 실시를 목적사업으로 하여" -/
  f2 : w.forOwnPurpose = true
  /-- [s13] 원문: "아무런 이익을 남기지 않고 국가가 정하여 준 실비기준으로 위 각 공익사업을 수행하여 왔고" -/
  f3 : w.atCost = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.purpose = some .generalPublic → Exempt w := by
  intro hp
  have h : PublicOrgExempt w := ⟨hf.f1, hp, hf.f2, Or.inr (Or.inl hf.f3)⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    authorityApproved := true
    forOwnPurpose := true
    atCost := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C84Nu100
