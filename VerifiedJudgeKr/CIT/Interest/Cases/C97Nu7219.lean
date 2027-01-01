import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1999-07-09 선고 97누7219 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-07-09_97누7219.md` (sha256 `852b5781bc4d8a07…`).
문장 대장: `docs/cit28/ledger/97누7219.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu7219

namespace I1

/-!
## 쟁점 97누7219-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s14] 원문: "이는 위 판례에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: enumerated_exceptions, permit_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1990. 5. 7.부터 1992. 2. 12.까지 사이에 소외 1 등으로부터 토지거래허가지역 내의 이 사건 토지 17 필지를 매수하여 그 무렵 잔금을 청산하고" -/
  f1 : w.settled = some 19920212
  /-- [s9] 원문: "부동산을 취득한 후 1년이 경과된 부동산" -/
  f2 : w.graceMonths = some 12
  /-- [s9] 원문: "1993 사업연도" -/
  f3 : w.fiscalYear = some 1993
  /-- [s9] 원문: "이 사건 토지 17 필지를 매수하여 그 무렵 잔금을 청산하고" -/
  f4 : w.ground = .unused
  /-- [s9] 원문: "이를 인도받은 후" -/
  f5 : w.handedOver = true
  /-- [s9] 원문: "1993. 5. 18.부터 1994. 5. 11.까지 사이에 소유권이전등기를 경료하였으나" -/
  f6 : w.heldOn = some 19930518
  /-- [s9] 원문: "토지거래허가를 받지 아니하여 매매계약이 유동적 무효 상태에 있었다" -/
  f7 : w.permitPending = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.specialAcquisition = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지를 업무에 직접 사용하지 아니한" -/
  a1 : ¬ w.directlyUsed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RealtyBody w ∧ ¬ JustifiedExcuse w := by
  refine ⟨?_, ?_⟩
  · simp only [RealtyBody, hf.f4]
    exact ⟨Or.inl ha.a1, Or.inr (Or.inr ⟨19920212, 12, 1993, 19930518, Or.inr ⟨hf.f1, by simp [hf.f8], fun _ => hf.f5⟩, hf.f2, hf.f3, Or.inl hf.f6, by decide, by decide⟩)⟩
  · rintro ⟨_, _, y, hy, h⟩
    rw [hf.f3, Option.some.injEq] at hy
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    settled := some 19920212
    graceMonths := some 12
    fiscalYear := some 1993
    ground := .unused
    directlyUsed := False
    handedOver := true
    heldOn := some 19930518
    permitPending := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu7219
