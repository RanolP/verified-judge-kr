import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2013-06-28 선고 2013다14903 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-06-28_2013다14903.md` (sha256 `a023cd5b920108b9…`).
문장 대장: `docs/broker33/ledger/2013다14903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2013Da14903

namespace I1

/-!
## 쟁점 2013다14903-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s11] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (vocab_gap): 순환: 목적물이 분양 세대인지 조합원으로 충원될 수 있는 지위인지가 바로 다툼이어서 목적물의 종류를 사실로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 피고들의 중개하에 이 사건 조합가입계약서" -/
  f3 : w.auctionAid = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .chance
    auctionAid := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다14903-2 — 보정용

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s17] 원문: "선량한 관리자로서의 주의의무를 위반하였다고 봄이 상당하다"

**미증명** (vocab_gap): 순환: 상대방이 입주시켜 줄 권한과 이행능력이 있는지까지 조사·설명할 사항인지가 다툼이어서, 권리관계로 적으면 의무가 저절로 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 피고들의 중개하에 이 사건 조합가입계약서 및 ○○주택의 합의이행각서를 작성받았는데" -/
  f2 : w.clientSide = some .acquirer
  /-- [s16] 원문: "○○주택이 임의분양 등을 해줄 수 없는 위험성 등에 대하여 원고에게 설명한 적은 없는 사실" -/
  f3 : w.explained = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer
    explained := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2013Da14903
