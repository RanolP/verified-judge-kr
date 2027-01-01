import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1995-07-28 선고 94다25735 (명의개서)

원문: precedent-kr `민사/대법원/대법원_1995-07-28_94다25735.md` (sha256 `cf3aad9faa49d113…`).
문장 대장: `docs/corpnull429/ledger/94다25735.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C94Da25735

namespace I1

/-!
## 쟁점 94다25735-1 — 검증용(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 없다
[s11] 원문: "위 통지한 사실만 가지고는 피고에게 명의개서를 요구한 것으로 보기 어렵다 할 것이므로"

**미증명** (no_facts): 순환: 행사할 수 없다는 결론에는 명의개서 청구가 부당하게 거절된 일이 없다는 점이 필요하다. 양수 사실의 통지가 명의개서 청구인지가 상고이유로 다툰 점이고 법원은 청구로 보기 어렵다고 결론지었다(s11). refused를 거짓으로 받으면 그 결론을 전제로 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 주식에 대한 명의개서절차를 마치지 아니한 사실" -/
  f1 : w.onRegister = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다25735-2 — 검증용(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s14] 원문: "이 사건 신주를 소외인이 적법하게 취득한 것으로 판단한 조치는 옳다고 여겨지고"

이 판결이 스스로 세운 법리로 증명함: new_shares_to_registered
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주주명부상 주주로 등재되어 있는 위 소외인" -/
  f1 : w.onRegister = some true
  /-- [s8] 원문: "주주명부상 주주로 등재되어 있는 위 소외인에게 합계 5,670주의 신주를 배정하였고" -/
  f2 : w.allottedToRegistered = some true
  /-- [s8] 원문: "위 소외인이 그 신주를 인수하여" -/
  f3 : w.subscribed = some true
  /-- [s8] 원문: "그 대금을 납입함으로써" -/
  f4 : w.paid = some true

theorem holding (w : World) (hf : Findings w) : AcquiresNewShares w := by
  exact ⟨hf.f2, hf.f1, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some true
    allottedToRegistered := some true
    subscribed := some true
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C94Da25735
