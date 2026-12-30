import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1991-05-28 선고 90누1359 (시외버스운송사업계획변경인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1991-05-28_90누1359.md` (sha256 `d46c3eea0ca90a3e…`).
문장 대장: `docs/admappeal27/ledger/90누1359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C90Nu1359

namespace I1

/-!
## 쟁점 90누1359-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s12] 원문: "원심의 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (other): 순환: 다툰 점이 180일을 지키지 못한 데 정당한 사유가 있는가인데, 제3자의 정당한 사유를 끌어내려면 기간 안에 청구할 수 있었다는 특별한 사정이 없다(¬ w.couldFile)는 법원의 평가를 전제로 받아야 한다. 그 평가 없이는 180일이 지났다는 것과 특별한 사정이 없으면 기간 안이라는 것까지만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 처분에 이해관계 있는 제3자의 자격으로 그 해 4.11. 교통부장관에게 행정심판청구를 한 사실" -/
  f1 : w.thirdParty = some true
  /-- [s11] 원문: "그 해 4.11. 교통부장관에게 행정심판청구를 한 사실" -/
  f2 : w.filed = some 19880411
  /-- [s11] 원문: "그 해 2.18. 참가인 회사의 운행개시 홍보물을 구해 보고서야 비로소 이 사건 처분이 있은 사실을 알게 되어" -/
  f3 : w.known = some (.actual 19880218)
  /-- [s11] 원문: "피고는 1987.5.16. 참가인 회사의 신청에 따라" -/
  f4 : w.acted = some 19870516
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.special = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ f, w.filed = some f ∧ PastActed w f) ∧ (¬ w.couldFile → (∀ j, w.couldKnow j → 19880218 ≤ j ∧ dayNum 19880218 ≤ dayNum j) → Timely w) := by
  refine ⟨⟨19880411, hf.f2, 19870516, hf.f4, Or.inl ⟨hf.f6, not_within_of w (by decide)⟩⟩, fun hc hj => ?_⟩
  have nb : NotBefore w 19880218 := by simp [NotBefore, hf.f3]
  exact ⟨19880411, Or.inl hf.f2, Or.inr (Or.inr ⟨Or.inr (Or.inr (Or.inr (Or.inr
    ⟨Or.inr (Or.inr ⟨hf.f1, fun j h => ⟨19880218, nb, hj j h⟩⟩), Or.inr
      ⟨19880218, 60, nb, baseDays_60 w hf.f5 (by decide) (by decide), within_of w (by decide)⟩⟩))),
    Or.inr (Or.inr ⟨hf.f1, hc⟩)⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    thirdParty := some true
    filed := some 19880411
    known := some (.actual 19880218)
    acted := some 19870516 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C90Nu1359
