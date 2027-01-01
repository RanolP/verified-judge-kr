import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1994-12-09 선고 94누6840 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-12-09_94누6840.md` (sha256 `10834c6452c58961…`).
문장 대장: `docs/pit96/ledger/94누6840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C94Nu6840

namespace I3

/-!
## 쟁점 94누6840-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s16] 원문: "양도차익의 범위에 관한 법리를 오해한 위법이 있다고 할 수 없으므로 논지도 역시 이유가 없다"

이 판결이 스스로 세운 법리로 증명함: plain_exchange
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고가 이 사건 토지에 관하여 기준시가에 의하여 산출한 양도차익" -/
  f1 : w.assessed = .standard
  /-- [s16] 원문: "서로 인접하고 있는 토지의 점거부분을 같은 면적만큼씩 분할하여 각 점거자에게 교환 양도한 것으로서" -/
  f2 : w.exchange = true
  /-- [s16] 원문: "각 교환토지에 대한 시가감정을 하는 등 그것이 각 교환토지의 금전가치를 표준으로 하는 가치적 교환이 아닌" -/
  f3 : w.exchangeAppraised = some false

theorem holding (w : World) (hf : Findings w) : ¬ CeilingDue w := by
  rintro (⟨_, h⟩ | ⟨_, h, _⟩) <;> exact h ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exchange := true
    exchangeAppraised := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C94Nu6840
