import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-02-24 선고 86누752 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-24_86누752.md` (sha256 `184bfe981ef631f7…`).
문장 대장: `docs/pit96/ledger/86누752.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu752

namespace I1

/-!
## 쟁점 86누752-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s18] 원문: "소득세법시행령 제170조 제1항 단서의 적용은 배제되어야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1984.2.23 위 각 토지는 금 1억 5,700만원으로" -/
  f1 : w.transferDate = some 19840223
  /-- [s14] 원문: "1984.2.23 위 각 토지는 금 1억 5,700만원으로" -/
  f2 : w.transferPrice = some 157000000
  /-- [s14] 원문: "위 토지들을 대금 1억 4,850만원에 매수하고" -/
  f3 : w.acqPrice = some 148500000
  /-- [s14] 원문: "합계 금 3억 5천만원에 이를 위 영동석유주식회사에 양도한 바 있고" -/
  f4 : w.transferredTo = .corporation
  /-- [s14] 원문: "원고가 이사건 토지들을 매수할 당시" -/
  f5 : w.asset = .realty
  /-- [s11] 원문: "그 양도가액은 실지양도가액으로 결정하고, 취득가액은 그 실지거래가액을 확인할 수 없다는 이유로" -/
  f6 : w.assessed = .mixed
  /-- [s14] 원문: "1985.3.22 이 사건 양도소득세 및 방위세의 부과처분을 하였다는 것" -/
  f7 : w.assessDate = some 19850322
  /-- [s9] 원문: "원고가 1982.4.11 소위 오동학과 공동으로 이사건 토지들을 소외 고태진 외 2명으로부터 매수하여" -/
  f8 : w.acqDate = some 19820411
  /-- [s9] 원문: "자산양도차익 예정신고를 하지 아니하자" -/
  f9 : w.prelim = .none
  /-- [s28] 원문: "원고는 같은해 5.21 과세당국에 이의신청을 하면서 그 실지양도가액 뿐아니라 실지취득가액에 관한 증빙서류들을 첨부하여 제출하였고" -/
  f10 : w.docsByFinalDeadline = true

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f6]
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f5⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, hf.f7]⟩
  exact Or.inr ⟨hB, .public hB (by simp [DecLacks, Lacks, hf.f1]) (Or.inr ⟨by simp [hf.f4], _, hf.f2⟩), ⟨_, hf.f2⟩, ⟨_, hf.f3⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19840223
    transferPrice := some 157000000
    acqPrice := some 148500000
    transferredTo := .corporation
    assessed := .mixed
    assessDate := some 19850322
    acqDate := some 19820411
    docsByFinalDeadline := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C86Nu752
