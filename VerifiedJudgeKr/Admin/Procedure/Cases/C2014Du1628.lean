import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2017-11-23 선고 2014두1628 (항만시설사용허가신청불허가처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2017-11-23_2014두1628.md` (sha256 `5624f4510b1c648f…`).
문장 대장: `docs/admproc21/ledger/2014두1628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2014Du1628

namespace I1

/-!
## 쟁점 2014두1628-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 어기지 않았다
[s37] 원문: "이 사건 제1처분에 행정절차법 제21조에 따른 사전통지나 의견제출 절차를 거치지 않은 위법이 없다고 본 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고의 항만시설 사용을 불허하는 처분" -/
  f1 : w.person = .addressee
  /-- [s19] 원문: "원고의 항만시설 사용을 불허하는 처분" -/
  f2 : w.act = .refusal
  /-- [s19] 원문: "피고 포항시장은 2012. 3. 9." -/
  f3 : w.dispDate = 20120309

theorem holding (w : World) (hf : Findings w) : ¬ w.specialRefusal → ¬ NoticeUnlawful w ∧ ¬ OpinionUnlawful w := by
  intro hs
  have h : ¬ Adverse w := by simp [Adverse, hf.f2, hs]
  exact ⟨not_notice_of_not_adverse w h, not_opinion_of_not_adverse w h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    dispDate := 20120309 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2014Du1628
