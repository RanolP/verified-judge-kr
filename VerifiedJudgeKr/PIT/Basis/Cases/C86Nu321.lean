import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-03-24 선고 86누321 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_86누321.md` (sha256 `f2c8de397bb724b6…`).
문장 대장: `docs/pit96/ledger/86누321.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu321

namespace I1

/-!
## 쟁점 86누321-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s19] 원문: "이 사건 과세처분중 위와 같이 밝혀지게 된 실지거래가액에 의하여 계산한 양도차익에 따라 산출된 세액을 초과하는 부분은 위법하다고 판단하고 있는 바, 기록에 의하여 검토하여 보면, 원심의 위 사실인정은 정당한 것으로 수긍되고 위 인정사실을 기초로 한원심의 판단 또한 위에서 설시한 당원의 견해에 따른 것으로서 정당한 것이라 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "1979.7.11자로 타에 양도하고도" -/
  f1 : w.transferDate = some 19790711
  /-- [s19] 원문: "1979.7.11 이를 대금 24,400,000원에 양도하여 원고의 몫으로 금 12,200,000원을 지급받은 사실이 인정되므로" -/
  f2 : w.transferPrice = some 12200000
  /-- [s19] 원문: "원고는 소외 조정순과 공동으로 1978.8.25 각 금 11,480,000원씩 출자하여 이 사건 부동산을 2분의 1지분 비율로 매수한 후" -/
  f3 : w.acqPrice = some 11480000
  /-- [s19] 원문: "위 부동산의 취득가액과 양도가액을 국세청장이 고시한 배율방법에 의한 기준시가로 평가하여 그 양도차익을 계산함으로써" -/
  f4 : w.assessed = .standard
  /-- [s19] 원문: "자산양도차익예정신고나 과세표준확정신고를 아니하였음에 대하여" -/
  f5 : w.prelim = .none
  /-- [s19] 원문: "자산양도차익예정신고나 과세표준확정신고를 아니하였음에 대하여" -/
  f6 : w.final = .none
  /-- [s19] 원문: "서울 관악구 봉천동 180의 164 대 271평방미터의 2분지 1지분" -/
  f7 : w.asset = .realty
  /-- [m2] 원문: "구 소득세법 (1979.8.14 법률 제3168호로 개정되기 전의 것) 제23조 제4항" -/
  f8 : w.lawBefore = some 3168
  /-- [m4] 원문: "동법시행령 (1979.12.31 대통령령 제9698호로 개정되기 전의 것) 제170조 제3항" -/
  f9 : w.decreeBefore = some 9698

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f4]
  exact Or.inl ⟨Or.inl (by simp [OldActualEra, LawLacks, Lacks, hf.f1]), ⟨_, hf.f2⟩, ⟨_, hf.f3⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19790711
    transferPrice := some 12200000
    acqPrice := some 11480000
    assessed := .standard
    lawBefore := some 3168
    decreeBefore := some 9698 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C86Nu321
