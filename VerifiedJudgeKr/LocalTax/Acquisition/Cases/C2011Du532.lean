import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2013-01-10 선고 2011두532 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-01-10_2011두532.md` (sha256 `d774454dfd052c28…`).
문장 대장: `docs/acq7/ledger/2011두532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2011Du532

namespace I1

/-!
## 쟁점 2011두532-1 — 보정용

법원의 결론: 성립하지 않는다
[s22] 원문: "피고의 이 사건 처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: union_money_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2004. 2. 24.경부터 2006. 3. 9.경까지 사이에 이 사건 비조합원용 토지를 포함한 이 사건 전체 사업부지를 매수하여 원고 명의로 소유권이전등기를 마치면서" -/
  f1 : w.registeredEarlier
  /-- [s20] 원문: "비로소 이 사건 비조합원용 토지를 취득함으로써" -/
  f2 : w.subject = .property
  /-- [s20] 원문: "사용검사를 받은 날인 2009. 3. 31." -/
  f3 : w.date = 20090331
  /-- [s19] 원문: "원고의 조합원들로부터 신탁받은 금전으로 2004. 2. 24.경부터 2006. 3. 9.경까지 사이에 이 사건 비조합원용 토지를 포함한 이 사건 전체 사업부지를 매수하여 원고 명의로 소유권이전등기를 마치면서" -/
  f4 : w.unionSource = some .boughtWithTrustedMoney

theorem holding (w : World) (hf : Findings w) : ¬ Liable w ∧ ¬ InspectionTiming w := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · simp only [Liable, hf.f2] at h
    exact h.1 (Or.inr (Or.inl hf.f1))
  · have h2 := h.2
    rw [hf.f4] at h2
    cases h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := 20090331
    registeredEarlier := True
    nonMemberShare := True
    unionSource := some .boughtWithTrustedMoney }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2011Du532
