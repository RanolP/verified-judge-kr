import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2011-03-24 선고 2010두25527 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-03-24_2010두25527.md` (sha256 `2fa07bdbb4b31c84…`).
문장 대장: `docs/adm19/ledger/2010두25527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2010Du25527

namespace I1

/-!
## 쟁점 2010두25527-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s11] 원문: "그 각 결손처분에 관한 취소처분은 공매처분을 위한 행정절차에 불과하여 행정처분이라고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: writeoff_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 각 결손처분에 관한 취소처분" -/
  f1 : w.act = some .writeoffCancel
  /-- [s11] 원문: "2002. 12. 24. 자 결손처분과 2003. 8. 26. 자 결손처분" -/
  f2 : w.writeoffDates = [20021224, 20030826]

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .writeoffCancelAfter2000 hf.f1 (by simp [hf.f2]) (by simp [hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .writeoffCancel
    writeoffDates := [20021224, 20030826] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두25527-2 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s14] 원문: "이 사건 공매통지 무효 확인 청구를 부적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: auction_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 공매통지 무효 확인 청구" -/
  f1 : w.act = some .auctionNotice

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .auctionNotice hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .auctionNotice }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010두25527-3 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s17] 원문: "결손처분의 취소는 결손처분에 의하여 일단 소멸된 납세의무를 부활시켜 다시 체납처분을 가능하게 하는 행정처분"

이 판결이 스스로 세운 법리로 증명함: writeoff_before
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "위 각 결손처분에 관한 취소처분" -/
  f1 : w.act = some .writeoffCancel
  /-- [s21] 원문: "1996. 12. 31. 자 결손처분과 1997. 12. 11. 자 결손처분" -/
  f2 : w.writeoffDates = [19961231, 19971211]

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .imposesDuty (.writeoffCancelBefore2000 hf.f1 (by simp [hf.f2]) (by simp [hf.f2]))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .writeoffCancel
    writeoffDates := [19961231, 19971211] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.TaxAction.Ledger.Cases.C2010Du25527
