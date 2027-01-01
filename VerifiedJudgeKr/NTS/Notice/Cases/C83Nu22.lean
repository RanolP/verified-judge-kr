import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1983-04-26 선고 83누22 (부가가치세부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1983-04-26_83누22.md` (sha256 `8ddf01cedd2f5f30…`).
원심: 서울고등법원 1982-12-22 선고 82구342, precedent-kr `세무/하급심/서울고등법원_1982-12-22_82구342.md` (sha256 `a88e60833035a830…`).
문장 대장: `docs/ntc9/ledger/83누22.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C83Nu22

namespace I1

/-!
## 쟁점 83누22-1 — hold-out(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s12] 원문: "이 사건 납세고지가 당연무효한 것이라고는 할 수 없다고 한 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: issue_date_voidable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 1982-12-22 선고 82구342 · a15] 원문: "납세고지서를 발부, 송달함에 있어 고지서작성일자란의 기재를 누락하고 그 세액의 산출근거란도 아무런 기재를 하지 아니하여 이를 밝히지 아니한"
  상급심이 수긍함: [s12] "이 사건 납세고지가 당연무효한 것이라고는 할 수 없다고 한 원심판단은 정당하고" -/
  f1 : Item.basis ∈ w.missing
  /-- [원심 서울고등법원 1982-12-22 선고 82구342 · a15] 원문: "고지서작성일자란의 기재를 누락하고"
  상급심이 수긍함: [s12] "이 사건 납세고지가 당연무효한 것이라고는 할 수 없다고 한 원심판단은 정당하고" -/
  f2 : Item.issueDate ∈ w.missing

theorem holding (w : World) (hf : Findings w) : OmissionNotVoid w .basis ∧ OmissionNotVoid w .issueDate := by
  exact ⟨⟨hf.f1, Or.inr (Or.inl rfl)⟩, ⟨hf.f2, Or.inr (Or.inr rfl)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    missing := [.basis, .issueDate] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C83Nu22
