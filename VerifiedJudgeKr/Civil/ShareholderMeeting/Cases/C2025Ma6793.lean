import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2026-04-02 선고 2025마6793 (의결권행사허용가처분[상법 제369조 제3항에 따른 상호주 의결권 제한이 문제 된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-04-02_2025마6793.md` (sha256 `74e8ba3079f99f48…`).
문장 대장: `docs/shmeet376/ledger/2025마6793.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2025Ma6793

namespace I1

/-!
## 쟁점 2025마6793-1 — 검증용(사후 검증)

법원의 결론: 문제된 의결권은 행사할 수 없다
[s38] 원문: "원심의 판단은 정당하고, 거기에 재항고이유 주장과 같은 상호보유 주식 의결권 제한 및 기준일에 관한 법리오해의 위법이 없다"

**미증명** (other): 순환: 외국회사인 소외 1 회사가 제369조 제3항의 자회사인지가 다투어졌고(제3 재항고이유), 자회사라는 평가(isSub)는 법원의 결론에서만 받을 수 있다. 지분 100%라는 사실에서 자회사를 끌어내는 규칙과 외국회사도 포함한다는 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "채무자는 호주법인인 ◇◇◇ Holdings Ltd.(이하 ‘소외 1 회사’라고 한다)의 지분 100%를" -/
  f1 : w.crossHolder = some .subsidiary
  /-- [s23] 원문: "채권자 발행 주식 합계 191,576주(발행주식총수의 10.03%)를 보유하게 되었다" -/
  f2 : w.crossHeld = some 191576
  /-- [s22] 원문: "채권자의 발행주식총수는 1,842,040주에서 1,910,845주로 증가하였고" -/
  f3 : w.crossTotal = some 1910845
  /-- [s26] 원문: "채무자는 2025. 3. 28. 오전 11시 32분경 이 사건 정기주주총회를 개최하면서" -/
  f4 : w.meetingDate = some 20250328

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ h t, w.crossHeld = some h ∧ w.crossTotal = some t ∧ t < 10 * h) ∧ (∃ d, w.meetingDate = some d ∧ 19840901 ≤ d) := by
  have _ := hf.f1
  exact ⟨⟨191576, 1910845, hf.f2, hf.f3, by decide⟩, 20250328, hf.f4, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crossHolder := some .subsidiary
    crossHeld := some 191576
    crossTotal := some 1910845
    meetingDate := some 20250328 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2025Ma6793
