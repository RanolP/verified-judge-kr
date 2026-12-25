import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2020-04-09 선고 2018두57490 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-09_2018두57490.md` (sha256 `8fc44a63c7609fbd…`).
문장 대장: `docs/nts81/ledger/2018두57490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2018Du57490

namespace I3

/-!
## 쟁점 2018두57490-3 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s54] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 피고의 상고이유 주장과 같이 과세전적부심 결정 전 처분유보의무 및 예외사유의 해석 등에 관한 법리를 오해하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2011. 3. 22. 위 각 법인세 중 2005 사업연도 귀속분의 부과제척기간이 임박하였다는 이유로" -/
  f1 : w.dispDate = some 20110322
  /-- [s18] 원문: "이 사건 과세전적부심사에 대한 심리가 계속 중이던" -/
  f2 : w.reviewStage = some .claimPending
  /-- [s52] 원문: "‘국세부과 제척기간의 만료일까지의 기간이 3개월 미만인 경우’" -/
  f3 : w.waitRaised = some [.limitation]
  /-- [s15] 원문: "2010. 11. 30. 원고에 대하여 위 각 사업연도 귀속분 법인세 과세예고 통지를 하였다" -/
  f4 : w.noticeDate = some 20101130
  /-- [s53] 원문: "위 과세처분의 부과제척기간 만료일인 2011. 3. 31." -/
  f5 : w.limitationEnd = some 20110331

theorem holding (w : World) (hf : Findings w) : WaitDefect w := by
  refine ⟨Or.inl ⟨_, hf.f1, by decide⟩, ⟨_, hf.f2, by decide⟩, fun g hg he => ?_⟩
  rw [hf.f3] at hg
  simp at hg
  subst hg
  obtain ⟨⟨n, e, hn, hl, hle⟩, _⟩ := he
  rw [hf.f4] at hn
  rw [hf.f5] at hl
  cases hn
  cases hl
  exact absurd hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20110322
    reviewStage := some .claimPending
    waitRaised := some [.limitation]
    noticeDate := some 20101130
    limitationEnd := some 20110331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS81.Cases.C2018Du57490
