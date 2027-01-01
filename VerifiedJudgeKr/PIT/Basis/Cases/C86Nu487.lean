import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-02-10 선고 86누487 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-10_86누487.md` (sha256 `3b12d648a7195921…`).
문장 대장: `docs/pit96/ledger/86누487.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu487

namespace I2

/-!
## 쟁점 86누487-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s12] 원문: "원심이 이 사건 소송에서 제출된 증비서류에 의하여 양도와 취득의 각 실지거래가액이 밝혀진 이상 그 실지거래가액에 의하여 세액을 산정하여야 할 것이라고 판단한 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1981.6.11. 위 공유지분에 대하여 다시 위 소외인에게 매도하기로 하는 매매계약을 체결하면서 그 환지평수 30평, 평당 100,000원씩 결가하여 대금 3,000,000원으로 정하고 위 차용금 1,300,000원은 대금의 일부(계약금)에 충당하고 같은 날 1,000,000원을 중도금조로 지급받은 사실" -/
  f1 : w.partPaidDate = some 19810611
  /-- [s9] 원문: "피고가 1985.2.14 원고에게 기준시가(국세청장이 고시한 특정지역)에 의하여 산출된 양도소득세 8,559,500원, 방위세 1,711,900원을 부과고지하였다는 것" -/
  f2 : w.assessed = .standard
  /-- [s9] 원문: "피고가 1985.2.14 원고에게 기준시가(국세청장이 고시한 특정지역)에 의하여 산출된 양도소득세 8,559,500원, 방위세 1,711,900원을 부과고지하였다는 것" -/
  f3 : w.assessDate = some 19850214
  /-- [s9] 원문: "평당 100,000원씩 결가하여 대금 3,000,000원으로 정하고" -/
  f4 : ∃ p, w.transferPrice = some p
  /-- [s9] 원문: "원고는 1975.9.15 위 종전 토지 50/5970지분(50평)을 500,000원(평당 10,000원에) 매수한 후" -/
  f5 : w.acqDate = some 19750915
  /-- [s9] 원문: "종전 토지 50/5970지분(50평)" -/
  f6 : w.asset = .realty
  /-- [s9] 원문: "원고는 1975.9.15 위 종전 토지 50/5970지분(50평)을 500,000원(평당 10,000원에) 매수한 후" -/
  f7 : ∃ a, w.acqPrice = some a

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f2]
  exact Or.inl ⟨Or.inl (Or.inr ⟨_, hf.f1, by decide⟩), hf.f4, hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessDate := some 19850214
    transferPrice := some 3000000
    acqPrice := some 500000
    acqDate := some 19750915
    partPaidDate := some 19810611 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C86Nu487
