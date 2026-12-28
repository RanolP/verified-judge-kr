import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 춘천지방법원 1999-10-07 선고 98노1147 (폭력행위등처벌에관한법률위반·특수공무집행방해·업무방해)

원문: precedent-kr `형사/하급심/춘천지방법원_1999-10-07_98노1147.md` (sha256 `a62c5ab924312002…`).
문장 대장: `docs/cba32/ledger/98노1147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C98No1147

namespace I1

/-!
## 쟁점 98노1147-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s117] 원문: "조정(調停)을 거치지 아니하였다고 하여 곧바로 쟁의행위의 정당성이 상실되는 것은 아니라고 봄이 상당하다"

**미증명** (other): 순환: 조정신청 전의 쟁의행위(순위 2 내지 6, 8)가 부당한 결과를 초래할 우려가 있는지(undueHarm)가 바로 다툰 점이다. 법원도 그 우려가 없다고 따로 말하지 않고 제반사정을 종합해 정당성이 상실되지 않는다고 했다. 투표에서 조합원 과반수가 찬성했다는 구절과 투표 단위도 없어 VoteOk도 서지 않는다. 조정절차를 거치지 않은 쟁의행위라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "노동조합은 1998. 1. 15.부터 같은 해 2. 23.까지 부분파업을 실시하였으며" -/
  f1 : w.strikeOn = some 19980115
  /-- [s116] 원문: "조정(調停)절차를 거치지 아니한 채 이루어졌으나" -/
  f2 : w.mediationClosed = some false
  /-- [s126] 원문: "노동조합원들의 비밀·무기명 투표 절차를 거쳐" -/
  f3 : w.voteHeld = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : MediationMissing w := by
  exact ⟨_, hf.f1, Or.inl ⟨by decide, hf.f2⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 19980115
    mediationClosed := some false
    voteHeld := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98노1147-2 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s124] 원문: "조정절차를 거친 이후에 이루어진 쟁의행위로 보아야 할 것이어서 이에 대한 절차적 정당성은 당연히 인정된다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s120] 원문: "중앙노동위원회의 조정종결결정 이후에 이루어진 각 쟁의행위" -/
  f1 : ∃ s, w.strikeOn = some s ∧ 19980430 ≤ s
  /-- [s57] 원문: "자주적인 교섭을 충분히 가질 것을 권고하면서 조정종결결정을 하였다" -/
  f2 : w.mediationClosed = some true
  /-- [s126] 원문: "노동조합원들의 비밀·무기명 투표 절차를 거쳐" -/
  f3 : w.voteHeld = some true

theorem holding (w : World) (hf : Findings w) : MediationDone w := by
  obtain ⟨s, hs, hd⟩ := hf.f1
  exact ⟨s, hs, Or.inl ⟨Nat.le_trans (by decide) hd, Or.inl hf.f2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 19980515
    mediationClosed := some true
    voteHeld := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C98No1147
