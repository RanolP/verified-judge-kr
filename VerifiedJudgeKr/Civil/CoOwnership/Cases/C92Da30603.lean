import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1993-01-19 선고 92다30603 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1993-01-19_92다30603.md` (sha256 `020bce1192703596…`).
문장 대장: `docs/coown265/ledger/92다30603.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C92Da30603

namespace I1

/-!
## 쟁점 92다30603-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s13] 원문: "대금분할을 명한 결론은 정당하고"

**미증명** (other): 순환: 현물분할을 할 수 없는지, 현저한 가액 감손의 염려가 있는지가 상고이유로 다툰 바로 그 점이다. 이를 w.severeLoss나 w.inKindImpracticable로 받으면 결론을 받는 것과 같다. 근거가 된 개별 사실(지분 9분의 1에 해당하는 62.1㎡가 건축물 대지면적의 최소한도 150㎡에 못 미침 등)에서 감손을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고와 피고가 8:1의 지분비율로 이 사건 토지인" -/
  f1 : w.claimantCoOwner = some true
  /-- [s9] 원문: "원고와 피고가 8:1의 지분비율로 이 사건 토지인" -/
  f2 : w.claimantShare = some (.frac 8 9)
  /-- [s13] 원문: "대금분할을 명한 결론" -/
  f3 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 8 9)
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92다30603-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s12] 원문: "이 근저당권은 분할 후 피고 단독소유가 될 토지에도 그 지분비율대로 존속하게 될 것이어서"

**미증명** (rule_gap): 법원은 현물분할을 한다고 가정하고 근저당권의 존속을 말했다. 규칙의 MortgageRemains는 분할이 이미 이루어져 단독소유가 된 것(SoleOwnership)을 요구하는데 이 사건에는 그런 분할이 없다. 원고가 주장한 근저당권 포기가 존속을 막는지에 관한 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고와 피고가 8:1의 지분비율로 이 사건 토지인" -/
  f1 : w.claimantCoOwner = some true
  /-- [s12] 원문: "현재 원고 소유지분에 대하여 소외 한국외환은행 명의로 근저당권이 설정되어 있고" -/
  f2 : w.shareMortgage = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    shareMortgage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C92Da30603
