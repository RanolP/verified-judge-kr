import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2007-07-12 선고 2005두12640 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-07-12_2005두12640.md` (sha256 `bfd33f8446692be7…`).
문장 대장: `docs/pit96/ledger/2005두12640.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2005Du12640

namespace I2

/-!
## 쟁점 2005두12640-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "소득세법상 기준시가에 의한 양도차익 산정에 관한 법리를 오해하여 필요한 심리를 다하지 아니한 나머지 판결결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 기준시가에 기초한 세액이 실지거래가액에 의한 양도차익(5,000만 원)을 넘는지를 심리하지 않은 원심을 파기환송했을 뿐 처분의 적법 여부를 정하지 않았다. 기준시가로 산출한 세액(standardTax)과 과세관청이 쓴 기준(assessed)을 말하는 구절도 없다(처분 세액 68,342,700원이 가산세를 뺀 기준시가 세액인지 판결문이 말하지 않는다). 2000년 양도분이고 양쪽 실지거래가액이 확인된다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고의 이 사건 부동산에 대한 실지취득가액을 4억 4,000만 원으로 인정한 것은 옳고" -/
  f1 : w.acqPrice = some 440000000
  /-- [s21] 원문: "매수한 후 2000. 12. 15." -/
  f2 : w.transferDate = some 20001215
  /-- [s22] 원문: "4억 9,000만 원이 실지양도가액이므로" -/
  f3 : w.transferPrice = some 490000000
  /-- [s22] 원문: "양도소득세를 실지거래가액(취득가액 2억 9,000만 원, 양도가액 3억 4,500만 원)으로 계산하여 신고한 후" -/
  f4 : w.prelim = .actual ∨ w.final = .actual
  /-- [s22] 원문: "피고는 2003. 6. 21. 원고에 대하여" -/
  f5 : w.assessDate = some 20030621
  /-- [s22] 원문: "원고는 이 사건 부동산의 양도로 인한 양도소득세를" -/
  f6 : w.asset = .realty
  /-- [m2] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되기 전의 것)" -/
  f7 : w.lawBefore = some 6292

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "원고가 이 사건 부동산의 실지양도가액으로 신고한 3억 4,500만 원은 실지양도가액이 아니고" -/
  a1 : ¬ w.filingConfirmed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraD w ∧ Found w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f6⟩
  exact ⟨⟨hS, by simp [LawHas, Has, hf.f2]⟩, ⟨490000000, hf.f3⟩, ⟨440000000, hf.f1⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqPrice := some 440000000
    transferDate := some 20001215
    transferPrice := some 490000000
    prelim := .actual
    assessDate := some 20030621
    lawBefore := some 6292 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C2005Du12640
