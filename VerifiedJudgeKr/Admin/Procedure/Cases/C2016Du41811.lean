import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2016-10-27 선고 2016두41811 (시정명령처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2016-10-27_2016두41811.md` (sha256 `1d325d9c29d310d9…`).
문장 대장: `docs/admproc21/ledger/2016두41811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du41811

namespace I1

/-!
## 쟁점 2016두41811-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s34] 원문: "원고에게 행정절차법에 따른 적법한 사전통지를 하거나 의견제출의 기회를 부여하였다고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 건축법 위반행위에 대한 시정명령" -/
  f1 : w.act = .command
  /-- [s8] 원문: "원고가 이 사건 각 건물의 관리자로서 이 사건 각 건물의 위법상태를 직접 초래하거나 또는 그에 관여하였으므로, 이 사건 건축법 위반행위에 대한 시정명령의 상대방" -/
  f2 : w.person = .addressee
  /-- [s27] 원문: "건축법 제14조 또는 제19조를 위반한 것이어서 시정명령이 나갈 것" -/
  f3 : w.subject = .general
  /-- [s28] 원문: "2014. 5. 15. 이 사건 처분을 하였다" -/
  f4 : w.dispDate = 20140515
  /-- [s28] 원문: "별도의 사전통지나 의견진술기회 부여 절차를 거치지 아니한 채" -/
  f5 : w.noticed = false
  /-- [s28] 원문: "의견진술기회 부여 절차를 거치지 아니한 채" -/
  f6 : w.opinionChance = false
  /-- [s28] 원문: "의견진술기회 부여 절차를 거치지 아니한 채" -/
  f7 : w.hearingHeld = false
  /-- [s33] 원문: "현장조사에서 원고가 위반사실을 시인하였다거나 위반경위를 진술하였다는 사정만으로는" -/
  f8 : w.grounds = [.admitted]

theorem holding (w : World) (hf : Findings w) : NoticeUnlawful w ∧ OpinionUnlawful w := by
  have hc : Covered w := ⟨by simp [Disposition, hf.f1], ⟨by simp [hf.f4], by simp [hf.f8]⟩, by simp [ExcludedSubject, hf.f3], by simp [hf.f8]⟩
  have ha : Adverse w := by simp [Adverse, hf.f1]
  have he : ¬ NoticeExcused w := by
    rintro ⟨g, hg, h⟩
    simp [hf.f8] at hg
    subst hg
    exact h
  refine ⟨⟨hc, ⟨ha, Or.inl hf.f2, ?_⟩, he⟩, ⟨hc, ⟨ha, Or.inl hf.f2, hf.f6, hf.f7⟩, ?_⟩⟩
  · intro h; simp [NoticeDone, hf.f5] at h
  · rintro (h | ⟨h, _⟩)
    · exact he h
    · simp [hf.f8] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20140515
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du41811
