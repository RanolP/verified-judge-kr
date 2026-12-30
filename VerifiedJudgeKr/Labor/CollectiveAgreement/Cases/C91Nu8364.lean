import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1992-04-14 선고 91누8364 (부당해고구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-04-14_91누8364.md` (sha256 `8b45b07bb2e1ffb1…`).
문장 대장: `docs/cba32/ledger/91누8364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C91Nu8364

namespace I1

/-!
## 쟁점 91누8364-1 — 보정용

법원의 결론: 문제 된 날에 단체협약이 효력이 있다
[s12] 원문: "원고가 참가인을 해고한 당시에도 위 단체협약의 효력이 존속중임을 전제로 하여"

이 판결이 스스로 세운 법리로 증명함: ext_not_3m
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1989. 1. 26. 그 노동조합과의 사이에 체결한 단체협약" -/
  f1 : w.concludedOn = some 19890126
  /-- [s9] 원문: "단체협약의 유효기간을 체결일로부터 1년으로 하되" -/
  f2 : w.termStart = some 19890126
  /-- [s9] 원문: "단체협약의 유효기간은 1990.1. 25.까지라고 할 것이지만" -/
  f3 : w.agreedEnd = some 19900125
  /-- [s9] 원문: "원고가 참가인을 해고한 1990. 7. 27." -/
  f4 : w.atDate = some 19900727
  /-- [s9] 원문: "위 유효기간이 만료되더라도 갱신체결을 위한 교섭이 진행중일 때에는 위 단체협약의 효력은 지속된다고 규정하고 있는 사실" -/
  f5 : w.ext = some .whileTalks
  /-- [s9] 원문: "위 해고 무렵에도 단체교섭이 계속되고 있던 사실" -/
  f6 : w.talksOngoing = some true
  /-- [s9] 원문: "그 무렵에는 원고와 노동조합이 단체협약의 갱신을 위한 단체교섭을 계속함으로써" -/
  f7 : w.newAgreement = some false

theorem holding (w : World) (hf : Findings w) : InForce w := by
  exact ⟨hf.f7, Or.inr ⟨_, hf.f4, Or.inl ⟨_, hf.f3, by decide⟩, Or.inr (Or.inr (Or.inl ⟨hf.f5, hf.f6, Or.inl (by decide)⟩))⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19890126
    termStart := some 19890126
    agreedEnd := some 19900125
    atDate := some 19900727
    ext := some .whileTalks
    talksOngoing := some true
    newAgreement := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C91Nu8364
