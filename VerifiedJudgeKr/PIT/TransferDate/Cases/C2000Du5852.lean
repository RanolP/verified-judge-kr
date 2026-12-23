import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2002-04-23 선고 2000두5852 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-23_2000두5852.md` (sha256 `552f15016d71870b…`).
문장 대장: `docs/pit98/ledger/2000두5852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2000Du5852

namespace I2

/-!
## 쟁점 2000두5852-2 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s10] 원문: "그 양도시기를 동업계약 체결일로 보아 이 사건 양도소득세부과의 제척기간이 경과하였다고 판단한 것은 정당하고"

**미증명** (no_facts): 법리(s9)는 양도시기를 "조합에 현물출자를 이행한 때"로 정하는데, 출자를 이행한 날을 날짜로 말하는 인정사실 구절이 없다. 판결문에 있는 날짜는 동업계약 체결일(1991. 3. 9., s7)뿐이고, 그 날 출자가 이행되었다는 것은 "그 양도시기를 동업계약 체결일로 보아 … 정당하고"(s10)라는 결론 구절에서만 나온다. 결론 구절을 전제로 삼으면 순환이므로 contributionDone을 인정사실로 두지 않았다. 처분이 전제한 양도시기를 말하는 구절도 없다. 현물출자의 이행일이 있으면 그 날이 양도시기라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 소외인과 동업계약을 체결하여 원고 소유인 이 사건 대지지분을 출자한 것으로 인정" -/
  f1 : w.kind = .partnershipContribution
  /-- [s7] 원문: "1991. 3. 9. 주택재건축을 위하여 공사업자인 소외인과의 사이에, 원고 등 소유자들은 위 연립주택의 부지를 제공하고 소외인은 그의 책임으로 공사비 등을 투자하여 연립주택 33세대를 신축하되 위 16인의 소유자들은 각 신축 주택 1세대씩을 소유하고 나머지는 소외인이 처분하기로 하는 내용의 계약을 체결" -/
  f2 : w.contract = some 19910309
  /-- [s10] 원문: "그 양도시기를" -/
  f3 : w.acquisition = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.contributionDone = some d → Timing w .contribution d := by
  intro d hd
  exact Timing.partnership d hf.f1 hd

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := .partnershipContribution
    contract := some 19910309 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C2000Du5852
