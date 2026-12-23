import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1996-12-10 선고 96누4022 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-10_96누4022.md` (sha256 `32878393a290a55e…`).
문장 대장: `docs/pit96/ledger/96누4022.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu4022

namespace I1

/-!
## 쟁점 96누4022-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "그에 기초하여 산정한 세액이 그 실지 양도차익의 범위를 넘는지의 여부를 심리한 다음, 그 실지 양도차익의 범위를 넘을 때에는 그 세액을 그 실지 양도차익의 범위로 제한하여 인정하여야 할 것임에도 불구하고"

**미증명** (court_undetermined): 대법원은 신고가 없어 기준시가로 산정해야 하는 경우에도 세액이 실지거래가액에 의한 양도차익을 넘을 수 없다는 법리를 밝히고, 원심이 세액이 실지 양도차익의 범위를 넘는지를 심리하지 않았다며 파기환송했다. 실지취득가액(원고 주장 680,000,000원)은 인정되지 않았고 한도 초과 여부의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고가 1991. 4. 6. 이 사건 아파트를 취득하였으나" -/
  f1 : w.acqDate = some 19910406
  /-- [s7] 원문: "1992. 12. 29. 소외 1에게 금 480,000,000원에 경락되어 1993. 7. 21. 그로 인한 소유권이전등기가 경료된 사실" -/
  f2 : ∃ d, w.transferDate = some d ∧ 19921229 ≤ d ∧ d ≤ 19930721
  /-- [s7] 원문: "1992. 12. 29. 소외 1에게 금 480,000,000원에 경락되어" -/
  f3 : w.transferPrice = some 480000000
  /-- [s7] 원문: "원고가 이 사건 아파트의 양도에 관하여 자산양도차익 예정신고나 과세표준 확정신고를 하지 아니하자" -/
  f4 : w.prelim = .none
  /-- [s7] 원문: "원고가 이 사건 아파트의 양도에 관하여 자산양도차익 예정신고나 과세표준 확정신고를 하지 아니하자" -/
  f5 : w.final = .none
  /-- [s7] 원문: "피고는 이 사건 아파트의 양도 및 취득 당시의 기준시가에 의하여 그 양도차익을 산정하여 이 사건 부과처분을 한 사실" -/
  f6 : w.assessed = .standard
  /-- [s7] 원문: "이 사건 아파트" -/
  f7 : w.asset = .realty
  /-- [s7] 원문: "이 사건 아파트" -/
  f8 : w.isHouse = true
  /-- [s7] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f9 : w.lawBefore = some 4661
  /-- [s7] 원문: "같은법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것, 이하 같다) 제170조 제4항 제3호" -/
  f10 : w.decreeBefore = some 14083

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19910406
    transferDate := some 19921229
    transferPrice := some 480000000
    assessed := .standard
    isHouse := true
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19921229, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C96Nu4022
