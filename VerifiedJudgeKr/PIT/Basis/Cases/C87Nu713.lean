import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-12-08 선고 87누713 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-12-08_87누713.md` (sha256 `a2bbacc24d9a92ed…`).
문장 대장: `docs/pit96/ledger/87누713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C87Nu713

namespace I2

/-!
## 쟁점 87누713-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s20] 원문: "원심이 이 사건 양도소득세를 실지거래가액에 의하지 아니하고 기준시가에 의하여 산출한 조치에도 주장하는 바와 같은 법리오해의 위법이 없다"

**미증명** (no_facts): 판결문에 양도일이 없고 법령의 개정 표기(제n호로 개정되기 전의 것)도 없어 기준시가 원칙 시기(StdEra w)를 세울 수 없다. 과세관청이 쓴 기준도 '원심이 기준시가에 의하여 산출한 조치'로만 나오고 피고가 기준시가로 과세했다는 구절은 없다. 약한 목표 ¬ FilingGround w도 1994년 이후의 신고 사유(실지거래가액 신고)를 배제할 시기 사실이 없어 증명하지 못했다(설문조사에 따른 가액 신고가 예정신고·확정신고인지도 판결문에 없다). 취득가액 증빙을 내지 않았으므로 구 시행령 제170조 제4항 제3호(증빙서류 제출)의 사유는 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "양도에 관한 계약서 등 증빙서류만 제출하였을 뿐 그 취득가액에 관한 증빙서류를 제출한 흔적을 찾아볼 수 없으므로" -/
  f1 : w.docsByFinalDeadline = false
  /-- [s27] 원문: "원심은 이 사건 토지의 대부분이 도로로 편입된 관계로" -/
  f2 : w.asset = .realty
  /-- [s27] 원문: "원고의 실제양도가액이 금 1,600,000원에 불과한 사실을 확정하고서도" -/
  f3 : w.transferPrice = some 1600000
  /-- [s27] 원문: "기준시가에 의한 양도차익을 금 5,876,074원으로 산출하고" -/
  f4 : w.standardGain = some 5876074

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FilingGround w → DecHas w 14083 19940101 ∨ EraC w ∨ EraD w := by
  intro g
  cases g with
  | docs _ _ hd _ => simp [hf.f1] at hd
  | filed94 _ h _ _ => exact Or.inl h
  | filed96 h _ _ => exact Or.inr (Or.inl h)
  | filed00 h _ _ => exact Or.inr (Or.inr h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferPrice := some 1600000
    standardGain := some 5876074 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C87Nu713
