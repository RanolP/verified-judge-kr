import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2020-07-23 선고 2017두66602 (조치명령무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2020-07-23_2017두66602.md` (sha256 `9636f7eddbd02310…`).
문장 대장: `docs/admproc21/ledger/2017두66602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2017Du66602

namespace I1

/-!
## 쟁점 2017두66602-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s27] 원문: "처분의 이유제시에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 처분서의 토지 표시("일원")로 처분 대상이 특정되는지가 다툼이고, 원심은 원고도 알 수 있다고 하여 풀었다(s26). 원인 사실을 특정되게 적었다는 것(docFacts)과 충분히 알 수 있었다는 것(knowable)이 모두 그 결론이다. 근거 법령을 적었다는 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "폐기물을 적정하게 처리할 것’을 명령하는 내용의 3차 조치명령" -/
  f1 : w.act = .command
  /-- [s15] 원문: "2015. 6. 26. 원고에게" -/
  f2 : w.dispDate = 20150626
  /-- [s25] 원문: "처분사유와 처분의 근거 법령이 모두 명시되어 있다" -/
  f3 : w.docLaw = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ w.docLaw = true := by
  exact ⟨by simp [Disposition, hf.f1], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20150626
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두66602-2 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s38] 원문: "“법원의 재판 또는 준사법적 절차를 거치는 행정기관의 결정 등에 따라 처분의 전제가 되는 사실이 객관적으로 증명되어 처분에 따른 의견청취가 불필요하다고 인정되는 경우”에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: facts_proven_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "폐기물을 적정하게 처리할 것’을 명령하는 내용의 3차 조치명령" -/
  f1 : w.act = .command
  /-- [s15] 원문: "2015. 6. 26. 원고에게" -/
  f2 : w.person = .addressee
  /-- [s15] 원문: "폐기물관리법 제48조 제1호에 따라" -/
  f3 : w.subject = .general
  /-- [s15] 원문: "2015. 6. 26. 원고에게" -/
  f4 : w.dispDate = 20150626
  /-- [s15] 원문: "별도의 사전 통지와 의견청취 절차를 밟지 않은 채" -/
  f5 : w.noticed = false
  /-- [s15] 원문: "별도의 사전 통지와 의견청취 절차를 밟지 않은 채" -/
  f6 : w.opinionChance = false
  /-- [s15] 원문: "별도의 사전 통지와 의견청취 절차를 밟지 않은 채" -/
  f7 : w.hearingHeld = false
  /-- [s45] 원문: "이 사건 처분이 행정절차법 시행령 제13조 제2호에서 정한 사전 통지, 의견청취의 예외사유에 해당한다고 판단하였다" -/
  f8 : w.grounds = [.factsProven]
  /-- [s13] 원문: "위 판결은 2015. 4. 3. 확정되었다" -/
  f9 : w.provenUntil = some 20150403
  /-- [s40] 원문: "‘이 사건 처분 당시’ 이 사건 토지에 방치된 이 사건 폐기물을 적정하게 처리하지 않고 있다는 이유로" -/
  f10 : w.premiseAt = some 20150626

theorem holding (w : World) (hf : Findings w) : NoticeUnlawful w ∧ OpinionUnlawful w := by
  have ha : Adverse w := by simp [Adverse, hf.f1]
  have hp : Party w := Or.inl hf.f2
  have hc : Covered w := ⟨by simp [Disposition, hf.f1], ⟨by simp [hf.f4], by simp [hf.f8]⟩, by simp [ExcludedSubject, hf.f3], by simp [hf.f8]⟩
  have hn : ¬ NoticeExcused w := by
    rintro ⟨g, hg, h⟩
    simp [hf.f8] at hg
    subst hg
    obtain ⟨⟨_, h⟩, _⟩ := h
    exact absurd (h _ _ hf.f9 hf.f10) (by decide)
  refine ⟨⟨hc, ⟨ha, hp, by simp [NoticeDone, hf.f5]⟩, hn⟩, ⟨hc, ⟨ha, hp, hf.f6, hf.f7⟩, ?_⟩⟩
  rintro (h | ⟨hg, _⟩)
  · exact hn h
  · simp [hf.f8] at hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20150626
    grounds := [.factsProven]
    provenUntil := some 20150403
    premiseAt := some 20150626 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2017Du66602
