import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2024-09-12 선고 2024다239364 (손해배상(기)[공인중개사가 부동산 중개 과정에서 임대차보증금 반환채무가 매수인에게 면책적으로 인수되지 않는다는 사정을 설명할 주의의무가 인정되는지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-09-12_2024다239364.md` (sha256 `22bf9fe6f4910a69…`).
문장 대장: `docs/broker33/ledger/2024다239364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2024Da239364

namespace I1

/-!
## 쟁점 2024다239364-1 — 검증용(사후 검증)

법원의 결론: 주의의무 위반이 없다
[s25] 원문: "피고 1이 공인중개사법 제29조 제1항의 주의의무를 위반하여 중개행위를 하였다고 볼 수 없다"

**미증명** (vocab_gap): 순환: ¬ DutyBreach에는 규칙이 담지 않은 다른 위반(otherBreach)과 중개하지 않은 계약서의 작성이 없다는 전제가 필요한데, 그 말은 다투어진 결론(제29조 제1항 위반이 아니다)뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외 1에게 이 사건 부동산에 관하여 소유권이전등기를 마쳐 주었다" -/
  f1 : w.clientSide = some .transferor
  /-- [s24] 원문: "피고 1이 중개 과정에서 원고에게 면책적 채무인수에 해당하여 채무를 면하게 되었다는 등의 그릇된 정보를 제공하였다고 볼만한 정황도 찾아볼 수 없다" -/
  f2 : w.wrongInfo = some false
  /-- [s10] 원문: "원고는 공인중개사인 피고 1의 중개로 2020. 5. 16. 소외 1과 이 사건 부동산에 관하여 매매대금 2억 8,000만 원의 매매계약" -/
  f3 : w.actDate = some 20200516
  /-- [s23] 원문: "이 사건 약정의 법적 성격" -/
  f4 : w.item = some .legalNature

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ DutyItem w ∧ ¬ ExplanationBreach w ∧ ¬ MisinformationBreach w := by
  have hd : ¬ DutyItem w := by simp [DutyItem, hf.f4]
  refine ⟨hd, fun h => hd h.1, fun h => ?_⟩
  have := h.2.1
  simp [hf.f2] at this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clientSide := some .transferor
    wrongInfo := some false
    actDate := some 20200516
    item := some .legalNature }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2024Da239364
