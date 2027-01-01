import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2010-02-11 선고 2007두14107 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-11_2007두14107.md` (sha256 `bf73e69d68bbaca1…`).
문장 대장: `docs/pit98/ledger/2007두14107.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2007Du14107

namespace I1

/-!
## 쟁점 2007두14107-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법 시행령(1994. 12. 31. 대통령령 제14467호로 전부 개정되기 전의 것) 제53조 제1항 제3호" -/
  f2 : w.decreeBefore = some 14467
  /-- [s11] 원문: "이 사건 부동산의 양도시기로 보아" -/
  f3 : w.acquisition = false
  /-- [s11] 원문: "매매대금 14,868,000,000원에 매도하되" -/
  f4 : w.kind = .sale
  /-- [s11] 원문: "원고 소유의 원심판결 별지1 기재 각 부동산" -/
  f5 : w.realEstate = true
  /-- [s11] 원문: "원고는 1994. 4. 25. 주식회사 국보" -/
  f6 : w.contract = some 19940425
  /-- [s11] 원문: "이 사건 매매계약의 제1회 중도금 지급일인 1994. 10. 25." -/
  f7 : w.firstPart = some 19941025
  /-- [s11] 원문: "중도금은 1994. 10. 25.부터 1996. 10. 25.까지 5회에 걸쳐 6개월마다 2,230,200,000원씩, 잔금 2,230,200,000원은 1997. 4. 25. 각 지급받고" -/
  f8 : w.nInst = some 6
  /-- [s11] 원문: "잔금 2,230,200,000원은 1997. 4. 25. 각 지급받고" -/
  f9 : w.lastDue = some (.on 19970425)
  /-- [s11] 원문: "잔금 2,230,200,000원은 1997. 4. 25. 각 지급받고" -/
  f10 : w.balanceDue = some 19970425
  /-- [s11] 원문: "제5회 중도금 및 잔금은 1996. 9. 5. 지급받은 사실" -/
  f11 : w.paid = some 19960905
  /-- [s11] 원문: "이 사건 매매계약의 제1회 중도금 지급일인 1994. 10. 25.을 이 사건 부동산의 양도시기로 보아 한 피고의 이 사건 부과처분" -/
  f12 : w.premise = some (.on 19941025)

theorem holding (w : World) (hf : Findings w) : NoRegBefore w 19941025 → Lawful w := by
  intro hr
  have hi : Installment w 19941025 := by
    refine ⟨newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide), Or.inr (Or.inl ⟨⟨by simp [decreeAllows, hf.f2], Or.inl (by decide)⟩, Or.inl (by simp [decreeLacks, hf.f2]), by simp [InstCount, hf.f8], Or.inl ⟨hf.f5, by simp [InstSpan, hf.f7, hf.f9]⟩⟩)⟩
  exact (Timing.instFirst 19941025 (Or.inl (by simp [decreeLacks, hf.f2])) hi hf.f7 (fun _ => hr)).lawful hf.f12 (by simp [Premise.Fits])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14467
    realEstate := true
    contract := some 19940425
    firstPart := some 19941025
    nInst := some 6
    lastDue := some (.on 19970425)
    balanceDue := some 19970425
    paid := some 19960905
    premise := some (.on 19941025) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2007Du14107
