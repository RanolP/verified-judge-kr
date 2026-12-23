import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1982-07-27 선고 80누371 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-07-27_80누371.md` (sha256 `e1a41320992220dc…`).
문장 대장: `docs/pit96/ledger/80누371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C80Nu371

namespace I1

/-!
## 쟁점 80누371-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s14] 원문: "원심의 조처는 수긍이 가고, 거기에 채증법칙 위배로 인한 사실오인의 위법이 없으며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1977.5.20 이를 양도한 후" -/
  f1 : w.transferDate = some 19770520
  /-- [s9] 원문: "그 시가표준액에 의하여 본건 토지의 양도가액을 금 17,578,000원, 취득가액을 금 1,025,430원으로 평가하여 이를 기준으로 양도소득금액을 산출하고 그 판시와 같이 본건 과세처분을 한 사실" -/
  f2 : w.assessed = .standard
  /-- [s13] 원문: "원고가 본건 토지를 1973.8. 매수한 취득가액과 그후 1977.5.20 이를 매도한 양도가액은 앞서 본 자산양도차익 예정신고시 신고한 위 각 금액인 사실을 인정하고" -/
  f3 : ∃ p, w.transferPrice = some p
  /-- [s13] 원문: "원고가 본건 토지를 1973.8. 매수한 취득가액과 그후 1977.5.20 이를 매도한 양도가액은 앞서 본 자산양도차익 예정신고시 신고한 위 각 금액인 사실을 인정하고" -/
  f4 : ∃ a, w.acqPrice = some a
  /-- [s9] 원문: "실지 양도가액을 금 32,227,000원, 실지취득가액을 금 19,946,250원으로 하여 자산양도차익 예정신고를 한 사실" -/
  f5 : w.prelim = .actual
  /-- [s9] 원문: "본건 토지를 매수하여 그 소유권을 취득하였다가" -/
  f6 : w.asset = .realty

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f2]
  exact Or.inl ⟨Or.inl (by simp [OldActualEra, LawLacks, Lacks, hf.f1]), hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19770520
    transferPrice := some 32227000
    acqPrice := some 19946250
    prelim := .actual }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨32227000, rfl⟩, ⟨19946250, rfl⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C80Nu371
