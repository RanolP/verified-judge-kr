import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2003-09-25 선고 2003허2119 (등록무효(의))

원문: precedent-kr `특허/하급심/특허법원_2003-09-25_2003허2119.md` (sha256 `4b0121b02925ade8…`).
문장 대장: `docs/design33/ledger/2003허2119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2003Heo2119

namespace I1

/-!
## 쟁점 2003허2119-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s49] 원문: "이 사건 의장은 의장법 제68조 제1항 제1호, 제16조 제1항에 따라 그 등록이 무효로 되어야 할 것인바"

**미증명** (vocab_gap): 순환: 원고가 다툰 두 의장의 유사(w.similar)를 법원 판단(s46)에서 그대로 받아야만 선다. 또 규칙은 인용의장 4가 무권리자의 출원이 아니라는 사실(earlierNonEntitled = false)을 요구하는데 판결문에 그 말이 없다. 출원일의 앞뒤와, 무권리자 출원이 아니면 선출원의 지위가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1999. 11. 26. / 2000. 9. 15." -/
  f1 : w.filed = some 19991126
  /-- [s25] 원문: "1999. 7. 21. / 2000. 6. 19." -/
  f2 : w.earlierFiled = some 19990721
  /-- [s25] 원문: "1999. 7. 21. / 2000. 6. 19." -/
  f3 : w.earlierStatus = some .registered
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ EarlierDay w ∧ (w.earlierNonEntitled = false → EarlierStands w) := by
  refine ⟨⟨19991126, hf.f1, by decide⟩, ⟨19991126, 19990721, hf.f1, hf.f2, by decide, ?_⟩, ?_⟩
  · intro p hp
    simp [hf.f4] at hp
  · intro h
    exact ⟨h, 19990721, hf.f2, by simp [hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19991126
    earlierFiled := some 19990721
    earlierStatus := some .registered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2003Heo2119
