import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2003-12-26 선고 2001도1863 (업무방해·노동조합및노동관계조정법위반)

원문: precedent-kr `형사/대법원/대법원_2003-12-26_2001도1863.md` (sha256 `cf4c789c74afeba6…`).
문장 대장: `docs/cba32/ledger/2001도1863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2001Do1863

namespace I1

/-!
## 쟁점 2001도1863-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s24] 원문: "위 각 쟁의행위는 그 절차에 있어서 정당하다고 판단한 것은 옳은 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "2000. 5. 15.경 각 지방노동위원회에 쟁의조정신청을 하고 그로부터 15일이 지난 후에 이 사건 각 쟁의행위가 이루어진 사실" -/
  f1 : ∃ s, w.strikeOn = some s ∧ 20000515 ≤ s
  /-- [s24] 원문: "쟁의조정신청을 하고 그로부터 15일이 지난 후에 이 사건 각 쟁의행위가 이루어진 사실" -/
  f2 : w.mediationClosed = some true

theorem holding (w : World) (hf : Findings w) : MediationDone w := by
  obtain ⟨s, hs, h⟩ := hf.f1
  exact ⟨s, hs, Or.inl ⟨Nat.le_trans (by decide) h, Or.inl hf.f2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 20000531
    mediationClosed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001도1863-2 — 검증용(사후 검증)

법원의 결론: 중재 회부 뒤의 쟁의행위 금지기간에 어긋난다
[s15] 원문: "이는 위력에 의한 업무방해죄에 해당한다고 판단한 것은 옳은 것으로 수긍이 가고"

**미증명** (no_facts): ArbitrationBan w에는 중재에 회부된 날과 쟁의행위를 한 날이 필요한데 판결문에 어느 날짜도 없다. s15의 '위 기간 동안에 노조원들로 하여금 집단적으로 노무의 제공을 거부하도록 하였다면'은 금지기간 안이라는 결론을 그대로 말하는 구절이어서, 이를 날짜 관계로 풀어 전제로 받으면 순환이다.
-/

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2001Do1863
