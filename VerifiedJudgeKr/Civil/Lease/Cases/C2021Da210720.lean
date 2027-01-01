import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2022-03-17 선고 2021다210720 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2022-03-17_2021다210720.md` (sha256 `b177ca1c6c88c700…`).
원심: 서울중앙지방법원 2021-01-28 선고 2020나32533, precedent-kr `민사/하급심/서울중앙지방법원_2021-01-28_2020나32533.md` (sha256 `155d95000a196446…`).
문장 대장: `docs/lease3/ledger/2021다210720.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2021Da210720

namespace I1

/-!
## 쟁점 2021다210720-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "자신의 임차권을 대항할 수 있고, 나아가 피고는 주택임대차보호법 제3조 제4항에 따라 임대인의 지위를 승계한다"

이 판결이 스스로 세운 법리로 증명함: nominee_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 2011. 1.경 소외인으로부터 이 사건 부동산을 임차한 후" -/
  f1 : w.leased = true
  /-- [s16] 원문: "주택의 명의수탁자인 소외인으로부터 그 주택을 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s11] 원문: "원고는 2011. 1.경 소외인으로부터 이 사건 부동산을 임차한 후 그 무렵 주택임대차보호법 제3조 제1항에 의한 대항요건을 갖추고" -/
  f3 : ∃ x y : Nat, w.delivered = some x ∧ w.registered = some y ∧ x ≤ 20111231 ∧ y ≤ 20111231
  /-- [s12] 원문: "피고는 2018. 11.경 위 확정판결에 기하여 소외인 명의의 소유권이전등기를 말소하고, 매매를 원인으로 한 피고 명의 소유권이전등기를 마쳤다" -/
  f5 : ∃ r : Nat, w.rivalDate = some r ∧ 20180101 ≤ r
  /-- [s12] 원문: "매매를 원인으로 한 피고 명의 소유권이전등기를 마쳤다" -/
  f7 : w.acquired = some .sale
  /-- [s12] 원문: "피고와 소외인이 계약명의신탁 약정을 체결하였고 소외인과 분양계약을 체결한 이 사건 조합도 이를 알고 있었으므로 소외인 명의 소유권이전등기는 무효이다.’라는 피고의 주장이 받아들여져 소외인에 대한 소유권이전등기의 말소등기, 이 사건 조합에 대한 소유권이전등기의 이행을 명하는 판결이 확정되었고, 피고는 2018. 11.경 위 확정판결에 기하여 소외인 명의의 소유권이전등기를 말소하고, 매매를 원인으로 한 피고 명의 소유권이전등기를 마쳤다" -/
  f8 : w.lessorNominee = true

theorem holding (w : World) (hf : Findings w) : NomineeTransferee w := by
  obtain ⟨x, y, hx, hy, hxb, hyb⟩ := hf.f3
  obtain ⟨r, hr, hrb⟩ := hf.f5
  exact ⟨hf.f8, ⟨hf.f1, Or.inl hf.f2⟩, ⟨.sale, hf.f7, by decide⟩, r, by simp [hf.f7, hr], effective_intro w r x y hx hy (by omega) (by omega)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 20110131
    registered := some 20110131
    rivalDate := some 20181130
    acquired := some .sale
    lessorNominee := true }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨20110131, 20110131, rfl, rfl, by decide, by decide⟩, ⟨20181130, rfl, by decide⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2021Da210720
