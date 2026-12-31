import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-07-11 선고 2024다222861 (회사에관한소송[주주가 회사를 상대로 이사 보수결의의 취소를 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-11_2024다222861.md` (sha256 `bdd23b21f76ceb9c…`).
문장 대장: `docs/shmeet376/ledger/2024다222861.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2024Da222861

namespace I1

/-!
## 쟁점 2024다222861-1 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s10] 원문: "원고가 이 사건 각 보수 지급 결의의 취소를 구할 소의 이익이 없게 되었다"

이 판결이 스스로 세운 법리로 증명함: reconfirmed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원심 변론종결일 후인 2024. 2. 29. 열린 피고 회사의 임시주주총회에서 원고가 취소를 구하는 이 사건 각 보수 지급 결의를 추인하는 결의가 이루어진 사실" -/
  f1 : w.ratified = some true
  /-- [s10] 원문: "이 사건 각 보수 지급 결의를 추인하는 결의" -/
  f2 : w.matter = some .officerPay
  /-- [s10] 원문: "원고가 취소를 구하는 이 사건 각 보수 지급 결의" -/
  f3 : w.suitKind = some .cancel

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 새로운 주주총회결의가 부존재 또는 무효라거나 결의가 취소되었다고 볼 자료가 없는 이상" -/
  a1 : ¬ w.ratifyDefective

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Reconfirmed w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ratified := some true
    matter := some .officerPay
    suitKind := some .cancel }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2024Da222861
