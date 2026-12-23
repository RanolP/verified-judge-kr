import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-04-11 선고 87누767 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-04-11_87누767.md` (sha256 `1a5d51f969d9e625…`).
문장 대장: `docs/pit96/ledger/87누767.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C87Nu767

namespace I1

/-!
## 쟁점 87누767-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s33] 원문: "원심은 원고가 소외 대영투자개발주식회사로부터 양도자산을 취득할 당시의 실지거래가액이 확인되는지의 여부에 관하여는 아무런 판단도 하지 아니한 채"

**미증명** (court_undetermined): 대법원은 법인에게서 취득할 당시의 실지거래가액이 확인되는지를 원심이 판단하지 않았다는 이유로 파기환송했을 뿐, 기준시가 과세가 적법한지 위법한지 결론을 내지 않았다. 실지취득가액이 확인되는지에 관한 인정사실도 없다. 취득 실지거래가액이 확인되면 기준시가 과세가 위법하다는 조건부 명제만 부분 증명했는데, 그것도 과세관청의 결정일과 시행령 개정 표기가 판결문에 없어 구 시행령 제170조 제4항 적용 시기(Dec1996Off w)를 가정으로 두었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고가 1982.9.4. 소외 대영투자개발주식회사로부터 이 사건 부동산을 취득하여" -/
  f1 : w.acqDate = some 19820904
  /-- [s24] 원문: "1983.12.28.소외 임원식에게 양도한 사실" -/
  f2 : w.transferDate = some 19831228
  /-- [s24] 원문: "이 사건 부동산을 취득하여" -/
  f3 : w.asset = .realty
  /-- [s30] 원문: "원고가 법인인 소외 대영투자개발주식회사로부터 양도자산을 취득한 이상" -/
  f4 : w.acquiredFrom = .corporation
  /-- [s26] 원문: "양도차익의 예정신고나 과세표준확정신고를 하지 않은 사실" -/
  f5 : w.prelim = .none
  /-- [s26] 원문: "양도차익의 예정신고나 과세표준확정신고를 하지 않은 사실" -/
  f6 : w.final = .none
  /-- [s26] 원문: "피고는 위 부동산의 취득당시와 양도당시의 기준시가에 의하여 양도차익을 계산하여" -/
  f7 : w.assessed = .standard
  /-- [s24] 원문: "1983.12.28.소외 임원식에게 양도한 사실" -/
  f8 : w.transferredTo = .individual

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Dec1996Off w → (∃ a, w.acqPrice = some a) → Unlawful w := by
  intro hD hA
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  simp only [Unlawful, hf.f7]
  exact Or.inr (Or.inr (Or.inl ⟨⟨hS, hD⟩, by simp [DecLacks, Lacks, hf.f2], Or.inl ⟨by simp [hf.f4], hA⟩⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19820904
    transferDate := some 19831228
    acquiredFrom := .corporation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C87Nu767
