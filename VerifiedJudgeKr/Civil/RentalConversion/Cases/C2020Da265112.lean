import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-02 선고 2020다265112 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2023-02-02_2020다265112.md` (sha256 `69b8e23735b284ab…`).
문장 대장: `docs/rent21/ledger/2020다265112.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2020Da265112

namespace I1

/-!
## 쟁점 2020다265112-1 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자가 아니다
[s28] 원문: "구 임대주택법 제21조 제1항 제4호에 따른 우선 분양전환 대상자가 될 수 없다"

**미증명** (vocab_gap): 입주 전에 임대차계약이 해지된 주택에 새로 선정된 임차인이라는 사실을 Route의 어느 값으로도 그대로 옮길 수 없다. afterCancel은 당첨이 취소된 부적격자의 주택, vacated는 입주자가 퇴거해 명도된 주택이라 판결문의 사실(입주 전 해지)과 다르다. 선착순 입주자인지가 다툰 점이므로 선착순이 아니라는 대법원의 판단을 전제로 받으면 순환이다. 배우자가 입주 당시 주택을 소유한 사실로 제1호(계속 무주택)와 제2호(입주 뒤 취득·처분)에 해당하지 않는 것만 부분 증명한다. 대법원의 결론도 제4호에 관한 것이고 제1호는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s12] 원문: "원고의 배우자 소외 2는 2012. 8. 9.부터 2016. 8. 5.까지 세종시에 아파트를 소유하고 있었는데" -/
  f2 : w.ownedAtStart = some true
  /-- [s12] 원문: "원고의 배우자 소외 2는 2012. 8. 9.부터 2016. 8. 5.까지 세종시에 아파트를 소유하고 있었는데" -/
  f3 : w.ownedBetween = some true
  /-- [s28] 원문: "구 임대주택법 제21조 제1항 제4호에 따른" -/
  f4 : w.basis = some (.cited .act2008)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.vacatedExcused → ¬ Continuous w ∧ ¬ Disposed w := by
  intro e
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rcases h.2.1 with k | ⟨-, k⟩
    · simp [hf.f2] at k
    · exact e k
  · have := h.2.1; simp [hf.f2] at this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    ownedAtStart := some true,
    ownedBetween := some true,
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2020Da265112
