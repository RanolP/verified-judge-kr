import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1997-01-24 선고 96누10461 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-01-24_96누10461.md` (sha256 `29d40cf3d1185af6…`).
문장 대장: `docs/gift48/ledger/96누10461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C96Nu10461

namespace I1

/-!
## 쟁점 96누10461-1 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s17] 원문: "같은 취지의 원심의 판단은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "거기에 출연하였다" -/
  f1 : w.heirContributed = true
  /-- [s16] 원문: "위 장학재단의 이사장으로 취임" -/
  f2 : w.heirIsDirector = some true
  /-- [s16] 원문: "박영장학재단" -/
  f3 : w.recipient = some .scholarship

theorem holding (w : World) (hf : Findings w) : ¬ OldHeirRoute w := by
  intro h
  rcases h.2 with h' | h'
  · rw [hf.f2] at h'; cases h'
  · rw [hf.f3] at h'; cases h'

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    heirContributed := true
    heirIsDirector := some true
    recipient := some .scholarship }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C96Nu10461
