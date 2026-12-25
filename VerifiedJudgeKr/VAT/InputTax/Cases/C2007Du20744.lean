import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2010-01-14 선고 2007두20744 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2007두20744.md` (sha256 `5d0f821e152cf6b5…`).
문장 대장: `docs/vat17/ledger/2007두20744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2007Du20744

namespace I1

/-!
## 쟁점 2007두20744-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "원심 판단에는 법 제17조 제2항 제4호, 시행령 제60조 제6항 소정의 토지관련 매입세액에 관한 법리를 오해하여"

**미증명** (court_undetermined): 토지 관련 매입세액은 아니라고 보았으나, 사업을 위한 매입세액인지 더 심리하라며 파기환송했다. 토지 소유자가 아니라는 부분만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2003. 7. 18.경 전주시 소유의 이 사건 토지를 연간 대부료 3,000,001,000원에 대부받아" -/
  f1 : w.spenderOwnsLand = some false
  /-- [s10] 원문: "토목공사와 토사매입 등의 토지 조성공사 비용으로" -/
  f2 : LandWork.formation ∈ w.landWork

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NonOwnerLand w := by
  exact ⟨hf.f1, List.ne_nil_of_mem hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    spenderOwnsLand := some false
    landWork := [LandWork.formation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2007Du20744
