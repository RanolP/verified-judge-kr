import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2007-11-16 선고 2005두15700 (주택조합설립인가취소처분의취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-11-16_2005두15700.md` (sha256 `c405d25c8d1a8464…`).
문장 대장: `docs/admproc21/ledger/2005두15700.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2005Du15700

namespace I1

/-!
## 쟁점 2005두15700-1 — 보정용

법원의 결론: 청문(제22조 제1항, 제21조 제2항) 절차를 어겼다
[s21] 원문: "피고가 법 제48조의2 제6호에 따른 청문을 실시하지 않은 채 이 사건 처분을 한 것은 위법하다고 하여야 한다"

**미증명** (other): 순환: 이 처분이 구 주택건설촉진법 제44조 제8항에 근거한 처분이어서 같은 법 제48조의2 제6호의 청문 대상이라는 것(w.hearingByLaw = true)이 다툰 결론이고, 법령 문장(s17)은 사실의 출처가 될 수 없다. 청문 대상이라는 점을 뺀 나머지 요건은 모두 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "조합설립인가를 취소하는 이 사건 처분" -/
  f1 : w.act = .licenseRevocation
  /-- [s20] 원문: "피고가 원고에 대한 조합설립인가를 취소하는" -/
  f2 : w.person = .addressee
  /-- [s21] 원문: "청문을 실시하지 않은 채 이 사건 처분을 한" -/
  f3 : w.hearingHeld = false
  /-- [s21] 원문: "달리 기록상 이 사건 처분이 청문을 실시하지 않아도 되는 예외적인 경우에 해당한다고 볼 자료가 없는" -/
  f4 : w.grounds = []

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ Party w ∧ ¬ HearingDone w ∧ ¬ HearingExcused w := by
  refine ⟨by simp [Disposition, hf.f1], Or.inl hf.f2, ?_, ?_⟩
  · intro h; simp [HearingDone, hf.f3] at h
  · rintro (⟨g, hg, _⟩ | ⟨hg, _⟩) <;> simp [hf.f4] at hg

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2005Du15700
