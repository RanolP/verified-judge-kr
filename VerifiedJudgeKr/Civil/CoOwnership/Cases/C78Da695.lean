import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1978-07-11 선고 78다695 (토지인도등)

원문: precedent-kr `민사/대법원/대법원_1978-07-11_78다695.md` (sha256 `196a16cbdee6631c…`).
문장 대장: `docs/coown265/ledger/78다695.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C78Da695

namespace I1

/-!
## 쟁점 78다695-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s10] 원문: "이 사건의 공유토지들에 대한 피고의 배타적인 사용수익을 합법화시킬 수는 없는 이치라고 보아야 할 것이다"

**미증명** (rule_gap): 쟁점은 피고의 배타적 사용이 정당한지인데 그것을 말하는 목표가 없다. 원고들의 청구가 인도인지 철거인지 금전인지 판결문에 적혀 있지 않아 DeliveryAt이나 Exclusion을 목표로 하면 법원이 하지 않은 말을 하게 된다. 피고에게 관리 결정에 따른 점유 권리가 없다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "공유자인 원고들과 피고와의 사이에" -/
  f1 : w.claimantCoOwner = some true
  /-- [s10] 원문: "이 사건 공유자의 한사람인 피고" -/
  f2 : w.party = some .coOwner
  /-- [s7] 원문: "피고도 이 사건 토지들에 대한 5분의 1의 지분권자로서" -/
  f3 : w.backingShare = some (.frac 1 5)
  /-- [s10] 원문: "피고가 배타적으로 전부 사용수익하고 있다고 함이, 원심이 확정한 사실이고 보면" -/
  f4 : w.exclusive = some true
  /-- [s10] 원문: "사용수익에 관하여 아무런 협의도 이루어진 바 없었음에도 불구하고" -/
  f5 : w.decidedForParty = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : UnbackedExclusive w ∧ ¬ EntitledByManagement w := by
  have hm : BackedByMinority w := ⟨_, hf.f3, by simp [Holding.Minority, Share.Minority]⟩
  refine ⟨⟨Or.inl hf.f2, hf.f4, hm, hf.f5⟩, ?_⟩
  rintro ⟨-, h | h⟩
  · exact backed_excl w h hm
  · simp [hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    backingShare := some (.frac 1 5)
    exclusive := some true
    decidedForParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C78Da695
