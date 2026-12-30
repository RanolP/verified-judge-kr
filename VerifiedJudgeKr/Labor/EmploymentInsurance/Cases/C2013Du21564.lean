import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2014-12-24 선고 2013두21564 (계약해지및위탁·인정제한등처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-12-24_2013두21564.md` (sha256 `ad6cc8566e4fed3c…`).
문장 대장: `docs/empins70/ledger/2013두21564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2013Du21564

namespace I1

/-!
## 쟁점 2013두21564-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "부정수급액 환수 처분 및 추가징수 처분에 관한 법리를 오해하여 필요한 심리를 다하지 아니한 위법이 있다"

**미증명** (court_undetermined): 대법원은 대리체크가 제적사유인지, 훈련교사가 이를 알면서 의무를 어기고 훈련을 계속했는지를 더 심리하라며 파기환송했다(s15-s17). 대리출석일 뒤의 훈련비용까지 부정하게 받은 것인지는 "볼 여지가 있다"고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "해당 훈련과정 종료일까지의 훈련비용으로 합계 1,312,740원을 받은 사실" -/
  f1 : w.recipient = some .self
  /-- [s13] 원문: "소외 2의 직업훈련카드로 대리체크를 하는 방법으로 소외 2가 지각을 한 것으로 처리하고" -/
  f2 : w.act = some .falseEntry

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ Deceptive w := by
  exact ⟨by simp [Addressee, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    act := some .falseEntry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2013Du21564
