import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1982-12-14 선고 82누315 (부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-12-14_82누315.md` (sha256 `5004d33b6dfa2f14…`).
문장 대장: `docs/nts55/ledger/82누315.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C82Nu315

namespace I1

/-!
## 쟁점 82누315-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s9] 원문: "본세에 관한 부분에 관하여는 그 전심절차를 거치지 아니하였고 또 그 제소기간 경과 후에 제소된 부적법한 것이라 할 것이니"

이 판결이 스스로 세운 법리로 증명함: amended_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 종합소득세부과처분 전부(본세포함)의 취소를 구하기에 이른 것" -/
  f1 : w.tax = .national
  /-- [s9] 원문: "원고가 이 사건 부과처분에 대한 심사청구 및 심판청구를 함에 있어서" -/
  f2 : (w.claim .tribunal).made = true
  /-- [s9] 원문: "이 사건 국세심판청구 기각결정을 1976.6.1 송달받은 후" -/
  f3 : (w.claim .tribunal).reinvest = false
  /-- [s9] 원문: "이 사건 국세심판청구 기각결정을 1976.6.1 송달받은 후" -/
  f4 : (w.claim .tribunal).notice = some 19760601
  /-- [s9] 원문: "이 사건 국세심판청구 기각결정을 1976.6.1 송달받은 후 60일 이내인 같은해 6.22이 사건 행정소송을 제기하였는데" -/
  f5 : w.suitFiled = some 19760622
  /-- [s9] 원문: "같은해 8.26 그 청구를 변경하여 이 사건 종합소득세부과처분 전부(본세포함)의 취소를 구하기에 이른 것" -/
  f6 : w.suitAmended = some 19760826
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.holidays = none

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  refine unlawful_of_suitLate w (suitLate_decision w .tribunal 19760601 19760826 (Or.inl hf.f1)
    (.amended _ hf.f6) (Or.inl ⟨rfl, hf.f2⟩) hf.f3 (noticed_self w hf.f4) ?_)
  simp only [SuitWithin, World.hol, hf.f7]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, notice := some 19760601 }
      | _ => {}
    suitFiled := some 19760622
    suitAmended := some 19760826 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 82누315-2 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s9] 원문: "이 사건 국세심판청구 기각결정을 1976.6.1 송달받은 후 60일 이내인 같은해 6.22이 사건 행정소송을 제기하였는데"

**미증명** (no_facts): 1999. 1. 1. 전 제소분이라 결정 통지일(1976. 6. 1.)을 기산일로 쓰려면 그 통지가 결정기간 안에 왔다는 사실(DeemedOff: 심판청구일과 보정기간)이 필요한데, 판결문에 심판청구일과 보정기간이 없어 구법의 기각 간주로 기산일이 앞당겨지지 않았음을 보일 수 없다. 필요적 전치, 제소일, 결정 통지일, 통지일부터 60일 안의 제소라는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "가산세부분의 취소를 구하다가 같은해 8.26 그 청구를 변경하여 이 사건 종합소득세부과처분 전부(본세포함)의 취소를 구하기에 이른 것" -/
  f1 : w.tax = .national
  /-- [s9] 원문: "원고가 이 사건 부과처분에 대한 심사청구 및 심판청구를 함에 있어서" -/
  f2 : (w.claim .review).made = true
  /-- [s9] 원문: "원고가 이 사건 부과처분에 대한 심사청구 및 심판청구를 함에 있어서" -/
  f3 : (w.claim .tribunal).made = true
  /-- [s9] 원문: "이 사건 국세심판청구 기각결정을 1976.6.1 송달받은 후" -/
  f4 : (w.claim .tribunal).notice = some 19760601
  /-- [s9] 원문: "이 사건 국세심판청구 기각결정을 1976.6.1 송달받은 후 60일 이내인 같은해 6.22이 사건 행정소송을 제기하였는데" -/
  f5 : w.suitFiled = some 19760622
  /-- [s9] 원문: "이 사건 행정소송을 제기하였는데 이때에는 가산세부분의 취소를 구하다가" -/
  f6 : w.suitAmended = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Mandatory w ∧ SuitDateL w 19760622 ∧ DecisionNoticed w .tribunal 19760601 ∧ SuitWithin w 19760601 19760622 := by
  exact ⟨Or.inl hf.f1, .filed _ hf.f6 hf.f5, noticed_self w hf.f4, suitWithin_of_le60 w _ _ (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .review => { made := true }
      | .tribunal => { made := true, notice := some 19760601 }
      | _ => {}
    suitFiled := some 19760622 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Appeal.Cases.C82Nu315
