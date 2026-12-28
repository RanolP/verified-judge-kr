import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2011-09-08 선고 2009다31260 (손해 배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-09-08_2009다31260.md` (sha256 `a979a08addc24f11…`).
문장 대장: `docs/shmeet376/ledger/2009다31260.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2009Da31260

namespace I1

/-!
## 쟁점 2009다31260-1 — 보정용

법원의 결론: 회사가 해임으로 인한 손해를 배상해야 한다
[s23] 원문: "임기만료 전 해임으로 인하여 원고가 입은 손해를 배상할 책임이 있다고 판단한 것은 정당하고"

**미증명** (no_facts): 순환: 정당한 이유가 없다는 것이 바로 다툼인데 이를 말하는 구절은 결론(s22)뿐이고, 불화 등 주관적 사정뿐이었다는(discordOnly) 구체적 사실이 없다. 총회 결의로 해임했다는 구절과 임기를 정한 정관·결의의 구절도 없어 RemovedInTerm도 낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "피고의 정당한 이유 없는 이사 해임으로 인한 손해배상책임의 범위를 원고가 해임된 2007. 4. 20.부터" -/
  f1 : w.removedFrom = some .board
  /-- [s23] 원문: "임기만료 전 해임" -/
  f2 : w.beforeTermEnd = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    removedFrom := some .board
    beforeTermEnd := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2009Da31260
