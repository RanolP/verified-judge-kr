import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1988-01-19 선고 87누757 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-01-19_87누757.md` (sha256 `05acfb369ca8fcc3…`).
문장 대장: `docs/pit96/ledger/87누757.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C87Nu757

namespace I1

/-!
## 쟁점 87누757-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s13] 원문: "피고가 이 사건 아파트당첨권의 양도차익을 기준시가에 의하지 아니하고 실지거래가액에 의하여 산정한 것은 위법하다고 판시한 원심의 판단부분은 위와 같은 법리를 오해한 잘못을 범한 것이라 할 것이다"

**미증명** (no_facts): 판결문에 양도일도, 과세관청의 결정일도, 법령의 개정 표기도 없어 구 시행령 제170조 제4항 제3호가 적용되는 시기(EraB w, 대통령령 제14083호 개정 전)를 세울 수 없다. 그 시기라면 실지거래가액 과세가 적법하다는 점(확정신고기한 전 증빙서류 제출 + 그 서류로 실지거래가액이 확인된다는 판단)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 이 사건 아파트당첨권의 양도차익을 기준시가에 의하지 아니하고 실지거래가액에 의하여 산정한 것" -/
  f1 : w.assessed = .actual
  /-- [s13] 원문: "이 사건 아파트당첨권" -/
  f2 : w.asset = .realtyRight
  /-- [s13] 원문: "원고는 과세표준확정신고기간이 지나기 전에 이 사건 아파트당첨권의 실지거래가격을 확인할 수 있는 증빙서류를 과세관청에 제출한 사실을 알 수 있으므로" -/
  f3 : w.docsByFinalDeadline = true
  /-- [s14] 원문: "이 사건 아파트당첨권을 소외 최영일에게 위 소요된 금액인 금 18,047,000원만을 받고 매도함으로써" -/
  f4 : w.transferPrice = some 18047000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 아파트당첨권의 실지거래가격을 확인할 수 있는 증빙서류를 과세관청에 제출한 사실을 알 수 있으므로" -/
  a1 : w.filingConfirmed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Unprovable w → EraB w → DecLacks w 14083 19940101 → Lawful w := by
  intro hU hB hD
  simp only [Lawful, hf.f1]
  exact Or.inr (Or.inr ⟨hB.1, Or.inl (.docs hB hD hf.f3 ⟨ha.a1, hU⟩)⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual
    asset := .realtyRight
    docsByFinalDeadline := true
    transferPrice := some 18047000
    filingConfirmed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C87Nu757
