import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1986-02-11 선고 85누350 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-02-11_85누350.md` (sha256 `8460c58a1cd945e0…`).
문장 대장: `docs/pit96/ledger/85누350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C85Nu350

namespace I1

/-!
## 쟁점 85누350-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s8] 원문: "기준싯가에 의하여 양도차익을 산출하여 한 피고의 이건 과세처분은 위법하다하여 취소한 조치를 기록에 의하여 검토하여 보아도 옳게 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "다시 1980.1.16경 나머지 토지 21,620평의 매수권을 원매자 67명을 대표한 소외 5 및 소외 6에게" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19800101 ≤ d ∧ d ≤ 19801231
  /-- [s8] 원문: "나머지 토지 21,620평의 매수권" -/
  f2 : w.asset = .realtyRight
  /-- [s8] 원문: "기준싯가에 의하여 양도차익을 산출하여 한 피고의 이건 과세처분" -/
  f3 : w.assessed = .standard
  /-- [s9] 원문: "이 사건 부동산에 관한 권리에 관한 원고의 취득가격과 양도가액을 실지거래가액에 의하여 평가한 조치는 정당하고" -/
  f4 : ∃ p, w.transferPrice = some p
  /-- [s9] 원문: "이 사건 부동산에 관한 권리에 관한 원고의 취득가격과 양도가액을 실지거래가액에 의하여 평가한 조치는 정당하고" -/
  f5 : ∃ a, w.acqPrice = some a
  /-- [m1] 원문: "구 소득세법 (1980.12.13. 법률 제3271호로 개정되기 전의것) 제23조 제4항" -/
  f6 : w.lawBefore = some 3271

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f3]
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  refine Or.inl ⟨Or.inl ?_, hf.f4, hf.f5⟩
  simp only [OldActualEra, LawLacks, Lacks, hd]
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19800116
    asset := .realtyRight
    transferPrice := some 100000000
    acqPrice := some 110167993
    lawBefore := some 3271 }

theorem consistent : Findings model := by
  exact ⟨⟨19800116, rfl, by decide, by decide⟩, rfl, rfl, ⟨_, rfl⟩, ⟨_, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C85Nu350
