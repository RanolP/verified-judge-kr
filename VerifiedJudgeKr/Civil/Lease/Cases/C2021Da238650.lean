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

**미증명** (rule_gap): 법원의 결론은 공동임차인 가운데 1인(소외 1)만 갖춘 대항요건의 효력이 나머지 공동임차인(한수원)의 보증금 지분을 포함한 임대차 전체에 미친다는 것이다(s16, s24). 규칙의 주민등록(registered)은 임차인 본인과 그 가족의 주민등록까지만 담고, 공동임차인 1인의 대항요건이 임대차 전체에 미친다는 법리는 규칙에 없다. 또 OppRequisites w를 증명하려면 인도일·전입신고일과 양수인의 소유권 취득일의 선후가 있어야 하는데, 판결문에는 소외 1의 입주일·전입신고일이 없다(임대차기간의 시작일 2018. 7. 18.만 있다). 양수인으로 문제된 진디앤씨의 매매(2019. 1. 9. 등기)는 통정허위표시인지에 관해 심리 미진으로 파기되어 상대방(rival)·취득일로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 2로부터 이 사건 아파트를 공동으로 임차하면서" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 아파트를 공동으로 임차하면서" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "임대차보증금은 2억 원으로 하되" -/
  f3 : w.deposit = some 200000000
  /-- [s10] 원문: "소외 1이 전입신고를 한 상태로 이 사건 아파트에 거주하였다" -/
  f4 : ∃ x : Nat, w.delivered = some x
  /-- [s10] 원문: "소외 1이 전입신고를 한 상태로" -/
  f5 : ∃ y : Nat, w.registered = some y
  /-- [s29] 원문: "소외 1이 이 사건 아파트에서 전출한 2019. 7. 18." -/
  f6 : w.lostDate = some 20190718

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ Perfected w := by
  obtain ⟨x, hx⟩ := hf.f4
  obtain ⟨y, hy⟩ := hf.f5
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, max x y, x, y, hx, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 200000000
    delivered := some 20180718
    registered := some 20180718
    lostDate := some 20190718 }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, ⟨20180718, rfl⟩, ⟨20180718, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2021Da238650
