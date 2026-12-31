import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2021-10-28 선고 2021다238650 (구상금등청구의소)

원문: precedent-kr `민사/대법원/대법원_2021-10-28_2021다238650.md` (sha256 `4b09cb124e73427f…`).
문장 대장: `docs/lease3/ledger/2021다238650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2021Da238650

namespace I1

/-!
## 쟁점 2021다238650-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s24] 원문: "소외 1이 취득한 대항력이 임대차 전체에 미친다고 판단한 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: cotenant_whole
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 2로부터 이 사건 아파트를 공동으로 임차하면서" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 아파트를 공동으로 임차하면서" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "임대차보증금은 2억 원으로 하되" -/
  f3 : w.deposit = some 200000000
  /-- [s29] 원문: "소외 1이 이 사건 아파트에서 전출한 2019. 7. 18." -/
  f6 : w.lostDate = some 20190718
  /-- [s9] 원문: "한국수력원자력 주식회사(이하 ‘한수원’이라 한다)와 그 직원인 소외 1은 2018. 7. 17. 소외 2로부터 이 사건 아파트를 공동으로 임차하면서" -/
  f7 : w.coTenancy = true
  /-- [s10] 원문: "소외 1이 전입신고를 한 상태로 이 사건 아파트에 거주하였다" -/
  f8 : ∃ x : Nat, w.coDelivered = some x
  /-- [s10] 원문: "소외 1이 전입신고를 한 상태로 이 사건 아파트에 거주하였다" -/
  f9 : ∃ y : Nat, w.coRegistered = some y

theorem holding (w : World) (hf : Findings w) : CoTenantPerfected w := by
  obtain ⟨x, hx⟩ := hf.f8
  obtain ⟨y, hy⟩ := hf.f9
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f7, x, y, hx, hy⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 200000000
    coTenancy := true
    coDelivered := some 20180718
    coRegistered := some 20180718
    lostDate := some 20190718 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2021Da238650
