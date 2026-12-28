import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1982-07-13 선고 81후74 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1982-07-13_81후74.md` (sha256 `d18db86685cf8cca…`).
문장 대장: `docs/design33/ledger/81후74.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C81Hu74

namespace I1

/-!
## 쟁점 81후74-1 — 보정용

법원의 결론: 선행디자인이 출원 전에 공지되었거나 반포된 간행물에 실렸다
[s13] 원문: "그 신규성 내지 비밀성을 잃어 공지로 된다고 할 것인즉"

**미증명** (vocab_gap): 순환: 납품받은 쪽에 비밀을 지킬 의무가 없다는 평가(¬ confined)를 받아야 선다. 비밀 상태인지가 다툰 점이었다. 납품한 곳이 국내라는 구절도 출원일도 없다. 출원 전에 비밀 약정 없이 동종업자에게 납품했고, 비밀의무가 없으면 공지라는 데까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.priority = none
  /-- [s13] 원문: "그 출원일 이전에 동종업자에게 납품한 사실" -/
  f2 : w.priorBeforeFiling = some true
  /-- [s13] 원문: "동종업자에게 납품한 사실" -/
  f3 : w.deliveredToTrade = true
  /-- [s13] 원문: "본건 의장과 동일한 형상 모양의 물품" -/
  f4 : w.sameShape = true
  /-- [s10] 원문: "일건 기록에서 그와 같은 증거를 찾아볼 수 없으므로" -/
  f5 : w.secrecyArranged = some false
  /-- [s13] 원문: "동종업자에게 납품한 사실" -/
  f6 : w.channel = some .known

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ (¬ w.confined → Public w) := by
  exact ⟨by simp [BeforeFiling, hf.f1, hf.f2], fun hc => Or.inr (Or.inl ⟨hf.f6, hf.f3, hf.f5, hc⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    deliveredToTrade := true
    sameShape := true
    secrecyArranged := some false
    channel := some .known }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 81후74-2 — 보정용

법원의 결론: 신규성 상실의 예외가 적용되지 않는다
[s19] 원문: "신규성 의제를 받기 위한 소정절차를 밟지 아니하였음은 피심판청구인이 이를 자인하는터이므로 논지는 그 이유가 없다고 할 것이며"

**미증명** (no_facts): 출원일이 판결문에 없어 어느 때의 절차 규정이 적용되는지 규칙이 정하지 못하고, 의사에 반한 공개였는지도 인정하지 않았다. 출원이 2014. 7. 1. 전이고 의사에 반한 공개가 아니면 예외가 적용되지 않는다는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "신규성 의제를 받기 위한 소정절차를 밟지 아니하였음은 피심판청구인이 이를 자인하는터" -/
  f1 : w.statedAtFiling = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ f, w.filed = some f ∧ f < 20140701) → w.againstWill ≠ some true → ¬ GraceApplies w := by
  rintro ⟨f, h0, hlt⟩ hn ⟨_, _, _, _, _, ⟨g, hg, hp⟩, _, _⟩
  rw [h0] at hg
  cases hg
  rcases hp with hp | hp | hp | hp
  · exact absurd hlt (Nat.not_lt.mpr (Nat.le_trans (by decide) hp))
  · simp [StatedAtFiling, hf.f1] at hp
  · exact absurd hlt (Nat.not_lt.mpr hp.1)
  · exact hn hp.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statedAtFiling := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C81Hu74
