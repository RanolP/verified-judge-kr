import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2010-05-13 선고 2010다3681 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2010-05-13_2010다3681.md` (sha256 `7ee5faf79c4cfebf…`).
문장 대장: `docs/mort360/ledger/2010다3681.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2010Da3681

namespace I1

/-!
## 쟁점 2010다3681-1 — 보정용

법원의 결론: 받은 돈이 최고액에서 공제되지 않는다
[s15] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고, 거기에 상고이유로 주장하는 바와 같은 공동근저당권의 우선변제권의 범위나 법정변제충당에 관한 법리오해 등의 위법이 없으며"

이 판결이 스스로 세운 법리로 증명함: voluntary_free
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "공동근저당권자인 피고들" -/
  f1 : w.kind = some .keun
  /-- [s10] 원문: "공동근저당권자인 피고들" -/
  f2 : w.jointLien = some true
  /-- [s11] 원문: "이 사건 공동근저당 목적물 등의 매매대금으로 피담보채권을 일부 임의변제 받았다" -/
  f3 : w.receipt = some .voluntarySale
  /-- [s17] 원문: "소외인 소유의 부동산에 관하여 개시된 임의경매절차에서 피고들이 근저당권에 기한 우선변제권을 행사하여 배당을 받는 것" -/
  f4 : w.ownerB = some .debtor
  /-- [s10] 원문: "공동근저당권자인 피고들이 채무자 겸 근저당권설정자인" -/
  f5 : w.ownerA = some .debtor

theorem holding (w : World) (hf : Findings w) : ¬ ReducesMax w := by
  rintro ⟨_, _, r, hr, h⟩
  rw [hf.f3] at hr
  cases hr
  rcases h with h | ⟨_, _, hb⟩ | ⟨_, hn⟩
  · simp [ByPriority] at h
  · rw [hf.f4] at hb
    cases hb
  · exact hn ⟨hf.f5, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    jointLien := some true
    receipt := some .voluntarySale
    ownerB := some .debtor
    ownerA := some .debtor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2010Da3681
