import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1989-12-12 선고 89누4123 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-12_89누4123.md` (sha256 `4ee9c92f07d6bf62…`).
문장 대장: `docs/vat26/ledger/89누4123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C89Nu4123

namespace I1

/-!
## 쟁점 89누4123-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s14] 원문: "이와 같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 빠진 사실: 외국법인이 기술분야 법인이라는 것, 과학기술처장관 승인, 기술용역 제공. s10은 셋 다 "…것이라면"의 가정 안에서만 말하고 다른 문장은 없다. 하급심(88구4265) 원문도 없다. 공급일(제35조 제2호 (다)목 삭제 전인 1999. 1. 1. 전)도 판결문에 없다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.foreignTechCorporation = true → w.scienceMinisterApproval = true → w.activity = .technicalService → (∃ d, w.supplyDate = some d ∧ d < 19990101) → Exempt w := by
  intro h1 h2 h3 h4
  have h : ForeignTechExempt w := ⟨h3, h1, h2, h4⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms partial_holding

end I1

namespace I2

/-!
## 쟁점 89누4123-2 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s25] 원문: "이와 같은 취지의 원심판단도 정당하고"

**미증명** (rule_gap): 쟁점은 외국인 개인 정윤의 강연 용역이 시행령 제35조 제1호 (차)목의 면세인지다. 규칙에 (차)목이 없고, s12의 고용관계 없음은 가정형이다. 외국 기술법인 전제((다)목, 거래내역 1~19번)는 이 용역(20번)에 관한 것이 아니다.
-/

end I2

end VJK.VAT.Exempt.Cases.C89Nu4123
