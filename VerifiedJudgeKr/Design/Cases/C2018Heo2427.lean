import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2018-09-14 선고 2018허2427 (권리범위확인(디))

원문: precedent-kr `특허/하급심/특허법원_2018-09-14_2018허2427.md` (sha256 `9d18128451038da7…`).
문장 대장: `docs/design33/ledger/2018허2427.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2018Heo2427

namespace I1

/-!
## 쟁점 2018허2427-1 — hold-out(사후 검증)

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s85] 원문: "확인대상디자인은 통상의 디자이너가 위 선행디자인들로부터 용이하게 창작할 수 있는 자유실시디자인에 해당하므로"

**미증명** (vocab_gap): 순환: 피고가 다툰 '선행디자인에서 쉽게 실시할 수 있다'는 평가(w.targetFromPrior)를 법원 판단(s81-s83, s85)에서 그대로 받아야만 선다. 또 법원은 선행디자인 2, 5에 7, 8을 결합했는데 World에는 선행디자인이 하나뿐이다. 선행디자인 5에 대해 출원 전 게재, 매체, 예외 주장 없음만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2014. 8. 27./ 2015. 3. 9." -/
  f1 : w.filed = some 20140827
  /-- [s31] 원문: "2013. 10. 2. 네이버 인터넷 블로그" -/
  f2 : w.priorDate = some 20131002
  /-- [s56] 원문: "전기통신회선을 통해" -/
  f3 : w.channel = some .online
  /-- [s31] 원문: "네이버 인터넷 블로그" -/
  f4 : w.openWebPosting = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.priority = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.graceInvoked = none
  /-- [s43] 원문: "소극적 권리범위확인심판을 청구하였다" -/
  f7 : w.scopeKind = some .negative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ ¬ FreeUseBarred w := by
  refine ⟨?_, ?_, not_grace_of_not_raised w hf.f6⟩
  · simp [BeforeFiling, hf.f1, hf.f2, hf.f5]
  · simp [ChannelCounts, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20140827
    priorDate := some 20131002
    channel := some .online
    openWebPosting := true
    scopeKind := some .negative }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018허2427-2 — hold-out(사후 검증)

법원의 결론: 선행디자인이 출원 전에 공지되었거나 반포된 간행물에 실렸다
[s59] 원문: "선행디자인 8은 이 사건 등록디자인의 출원 전에 공지된 것이라고 판단된다"

**미증명** (vocab_gap): 순환: 피고가 선행디자인 8의 공지성을 다투었다. 규칙의 Public은 비밀을 지킬 의무가 있는 사람들만 본 것이 아니라는 평가(¬ w.confined)를 요구하는데, 이를 받칠 구절은 '불특정 다수인이 볼 수 있는 상태에 놓여 있었다'(s59)는 다툰 결론뿐이다. 게시일과 매체, 비밀 사정이 없으면 공지라는 데까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "출원일(2014. 8. 27.)" -/
  f1 : w.filed = some 20140827
  /-- [s59] 원문: "2013. 11. 28.자로 위 네이버 지식iN에 게시된 것이 발견되는" -/
  f2 : w.priorDate = some 20131128
  /-- [s59] 원문: "네이버 지식iN에 게시된" -/
  f3 : w.channel = some .online
  /-- [s59] 원문: "네이버 지식iN에 게시된" -/
  f4 : w.openWebPosting = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.priority = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ (w.confined ∨ Public w) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [BeforeFiling, hf.f1, hf.f2, hf.f5]
  · simp [ChannelCounts, hf.f1, hf.f3]
  · by_cases h : w.confined
    · exact Or.inl h
    · exact Or.inr ⟨h, Or.inr (Or.inr (Or.inr ⟨hf.f3, hf.f4⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20140827
    priorDate := some 20131128
    channel := some .online
    openWebPosting := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2018Heo2427
