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

법원의 결론: 손해배상책임(공제금 지급책임)이 없다
[s11] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: future_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 피고들도 이 사건 조합가입계약 체결 무렵에 이미 원고를 제외하고도 6명이나 더 조합원으로 충원하는 계약을 중개하였을 뿐 아니라" -/
  f1 : w.object = some .chance
  /-- [s16] 원문: "동·호수 추첨도 하기 전에 일시에 대금을 완납하도록 한 점" -/
  f2 : w.object = some .chance
  /-- [s16] 원문: "위 피고들의 중개하에 이 사건 조합가입계약서" -/
  f3 : w.auctionAid = some false

theorem holding (w : World) (hf : Findings w) : ¬ PoolLiable w := by
  refine not_poolLiable_of_act w ?_
  intro h
  rcases h with h | h
  · exact not_brokerageAct_of_object w (not_objectOk_of w hf.f1 (by simp [Obj.Covered])) h
  · rw [hf.f3] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .chance
    auctionAid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다14903-2 — 보정용

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s17] 원문: "선량한 관리자로서의 주의의무를 위반하였다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "임의분양 등을 통해 원고를 이 사건 아파트에 입주하게 하도록 할 수 있는 권한이나 능력이 있는지 여부" -/
  f1 : w.item = some .rights
  /-- [s16] 원문: "위 피고들의 중개하에 이 사건 조합가입계약서 및 ○○주택의 합의이행각서를 작성받았는데" -/
  f2 : w.clientSide = some .acquirer
  /-- [s16] 원문: "○○주택이 임의분양 등을 해줄 수 없는 위험성 등에 대하여 원고에게 설명한 적은 없는 사실" -/
  f3 : w.explained = some false

theorem holding (w : World) (hf : Findings w) : DutyBreach w := by
  exact Or.inl ⟨by simp [DutyItem, hf.f1], hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer
    explained := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2013Da14903
