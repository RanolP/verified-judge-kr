import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-12-26 선고 89누1971 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-26_89누1971.md` (sha256 `617ed9eb7a5647b6…`).
문장 대장: `docs/pit96/ledger/89누1971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu1971

namespace I1

/-!
## 쟁점 89누1971-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s27] 원문: "이 사건 양도소득세는 실지거래가액에 의하여 산정하여야 할 것이어서 피고가 이를 기준시가에 의하여 산정한 것은 위법하다고 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 부동산의 양도(양도일 1982.3.20)" -/
  f1 : w.transferDate = some 19820320
  /-- [s13] 원문: "구 소득세법(1982.12.21. 법률 제3576호로 개정되기 이전의 것) 제23조 제4항" -/
  f2 : w.lawBefore = some 3576
  /-- [s8] 원문: "1982.3.20. 이 사건 토지 및 건물을 소외 박인구에게 취득가액에도 미치지 못하는 금 402,500,000원에 양도한 사실" -/
  f3 : w.transferPrice = some 402500000
  /-- [s8] 원문: "결국 이 사건 건물의 신축자금으로 도합금 417,929,400원을 지급한 사실" -/
  f4 : ∃ a, w.acqPrice = some a
  /-- [s27] 원문: "피고가 이를 기준시가에 의하여 산정한 것" -/
  f5 : w.assessed = .standard
  /-- [s8] 원문: "이 사건 토지 및 건물을 소외 박인구에게" -/
  f6 : w.asset = .realty
  /-- [s8] 원문: "이 사건 토지 및 건물을 소외 박인구에게" -/
  f7 : w.transferredTo = .individual
  /-- [s17] 원문: "원고가 자산양도차익예정신고시에 신고한 실지거래가액 및 제출한 증빙자료가 다소 미흡하기는 하나" -/
  f8 : w.prelim = .actual

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f5]
  exact Or.inl ⟨Or.inl (by simp [OldActualEra, LawLacks, Lacks, hf.f1]), ⟨⟨402500000, hf.f3⟩, hf.f4⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19820320
    lawBefore := some 3576
    transferPrice := some 402500000
    acqPrice := some 455729400
    prelim := .actual }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨455729400, rfl⟩, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C89Nu1971
