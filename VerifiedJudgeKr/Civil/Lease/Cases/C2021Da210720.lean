import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2022-03-17 선고 2021다210720 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2022-03-17_2021다210720.md` (sha256 `b177ca1c6c88c700…`).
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
[s16] 원문: "명의신탁자인 피고에 대해서 자신의 임차권을 대항할 수 있고"

**미증명** (no_facts): 요건 충족(OppRequisites)은 피고(양수인)의 취득이 1981. 3. 5. 전 가등기에 기한 본등기가 아닐 것을 요구한다(NotPreActProvisional). 판결문은 아파트를 재건축사업으로 신축했고(s9) 2002. 1.경 소외인 명의 등기를, 2018. 11.경 피고 명의 등기를 마쳤다고(s10, s12) 적을 뿐, 신축·보존등기일이나 피고 앞 등기에 앞선 가등기의 유무를 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 2011. 1.경 소외인으로부터 이 사건 부동산을 임차한 후" -/
  f1 : w.leased = true
  /-- [s16] 원문: "주택의 명의수탁자인 소외인으로부터 그 주택을 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s11] 원문: "원고는 2011. 1.경 소외인으로부터 이 사건 부동산을 임차한 후 그 무렵 주택임대차보호법 제3조 제1항에 의한 대항요건을 갖추고" -/
  f3 : ∃ x y : Nat, w.delivered = some x ∧ w.registered = some y ∧ x ≤ 20111231 ∧ y ≤ 20111231
  /-- [s12] 원문: "매매를 원인으로 한 피고 명의 소유권이전등기를 마쳤다" -/
  f4 : w.rival = .transferee
  /-- [s12] 원문: "피고는 2018. 11.경 위 확정판결에 기하여 소외인 명의의 소유권이전등기를 말소하고, 매매를 원인으로 한 피고 명의 소유권이전등기를 마쳤다" -/
  f5 : ∃ r : Nat, w.rivalDate = some r ∧ 20180101 ≤ r

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ ∃ r : Nat, refDate w = some r ∧ EffectiveBefore w r := by
  obtain ⟨x, y, hx, hy, hxb, hyb⟩ := hf.f3
  obtain ⟨r, hr, hrb⟩ := hf.f5
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, r, by simp [refDate, hf.f4, hr], effective_intro w r x y hx hy (by omega) (by omega)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 20110131
    registered := some 20110131
    rivalDate := some 20181130 }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨20110131, 20110131, rfl, rfl, by decide, by decide⟩, rfl, ⟨20181130, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2021Da210720
