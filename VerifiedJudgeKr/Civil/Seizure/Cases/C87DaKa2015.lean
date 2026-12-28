import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1987-12-22 선고 87다카2015 (연금)

원문: precedent-kr `민사/대법원/대법원_1987-12-22_87다카2015.md` (sha256 `383052a188008b3a…`).
문장 대장: `docs/seiz246/ledger/87다카2015.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C87DaKa2015

namespace I1

/-!
## 쟁점 87다카2015-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s21] 원문: "원래 채권압류(가압류포함)가 경합되어 있는 경우 그 압류채권자 중의 한사람에게 되어진 전부명령은 무효"

**미증명** (vocab_gap): 송달 당시 채권액(claimAmount)은 압류할 수 있는 부분의 액수인데, 피압류채권이 압류가 금지된 퇴역연금일시금인지를 대법원이 "위반하여 내려진 것이라 하여도"라고 가정으로만 말해 그 액수를 정할 수 없다. 다른 압류가 모두 채권의 일부에 대한 것이어서 채권액이 없으면 경합을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "같은 법원이 같은 달 21 결정한 채권자는 소외 장 윤자 채무자는 원고, 제3채무자는 피고(소관 반여우체국)로 하는 위 예탁금 중 금 7,000,000원의 반환청구채권에 대한 채권가압류결정(이하 제2채권가압류결정이라고 한다)을 각 송달받고 1986.2.26 원고에게 위 지급 위탁받은 퇴역연금일시금 중 위 제1, 2채권가압류결정에 의하여 가압류된 금 13,500,000원을 공제한 금 16,140,710원만을 지급하였는 바 같은 우체국은 또 같은 달 28 부산지방법원이 결정한 채권자는 소외 김의수, 채무자는 원고, 제3채무자는 피고(소관 반여우체국)로 하는 원고가 피고에 대하여 가지는 위 예탁금 중 금 15,000,000원에 대한 채권가압류결정(이하 제3채권가압류결정이라고 한다)을, 1986.3.3경 서울지방법원 의정부지원이 결정한 위 양효순의 채권가압류를 본압류로 전이하는 압류 및 전부명령을 1986.3.19경에는 같은 법원 지원이 1986.3.19 결정한 채권자는 위 김의수, 채무자는 원고, 제3채무자는 피고로 하는 위 출급청구채권 중 금20,000,000원에 대한 채권압류 및 추심명령을 각 송달받았으나 서울민사지방법원으로부터 위 제1, 2가압류결정에 대한 이의사건에서 1986.3.25" -/
  f1 : w.rivals = [{ kind := .provisional, whole := some false, amount := some 7000000, timing := some .before, lapse := some .after }, { kind := .provisional, whole := some false, amount := some 15000000, timing := some .before }, { kind := .attachment, whole := some false, amount := some 20000000, timing := some .after, lapse := some .after }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s9] 원문: "원고명의로 예탁된 예탁금 중 6,500,000원의 반환청구채권에 대한 채권가압류결정" -/
  f3 : w.seized = some 6500000
  /-- [s9] 원문: "채권가압류를 본압류로 전이하는 압류 및 전부명령" -/
  f4 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : liveSum w w.rivals = 22000000 ∧ ((∃ c, w.claimAmount = some c ∧ c ≤ 13500000) → OverlapVoid w) := by
  have h : liveSum w w.rivals = 22000000 := by
    simp [hf.f1, liveSum, Rival.live, Rival.arrived, Rival.lapsed]
    try decide
  refine ⟨h, fun ⟨c, hc, hle⟩ => ⟨hf.f4, by simp [hf.f2], Or.inr ⟨⟨_, by rw [hf.f1]; exact List.mem_cons_self _ _, ?_⟩, ?_, c, 6500000, hc, hf.f3, ?_⟩⟩⟩
  · simp [Rival.live, Rival.arrived, Rival.lapsed]
  · intro r hr
    rw [hf.f1] at hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl <;> decide
  · rw [h]
    exact Int.lt_of_le_of_lt hle (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .provisional, whole := some false, amount := some 7000000, timing := some .before, lapse := some .after }, { kind := .provisional, whole := some false, amount := some 15000000, timing := some .before }, { kind := .attachment, whole := some false, amount := some 20000000, timing := some .after, lapse := some .after }]
    seized := some 6500000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C87DaKa2015
