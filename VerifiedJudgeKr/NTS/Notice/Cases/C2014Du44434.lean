import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2015-03-20 선고 2014두44434 (양도소득세및가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-03-20_2014두44434.md` (sha256 `324da718826e34d4…`).
문장 대장: `docs/ntc9/ledger/2014두44434.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2014Du44434

namespace I1

/-!
## 쟁점 2014두44434-1 — 검증용(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s27] 원문: "양도소득세 본세에 관한 납세고지가 위법하다고 볼 수는 없다"

**미증명** (no_facts): 법리(s20)는 귀속연도·과세표준·산출근거를 적으면 된다고 하는데, 고지서의 귀속연도 기재를 인정한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "원고에게 양도소득세를 부과하는 이 사건 처분" -/
  f1 : w.tax = some .income
  /-- [s25] 원문: "‘과세표준 120,173,800원, 세율 36%" -/
  f2 : .base ∈ w.written

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    written := [.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두44434-2 — 검증용(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s31] 원문: "가산세의 납세고지에 관한 법리 등을 오해하여 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: prior_doc_must_state, separate_penalties
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "이 사건 신고불성실가산세와 납부불성실가산세를 부과한 이 사건 납세고지서" -/
  f1 : .underReport ∈ w.penalties ∧ .underPayment ∈ w.penalties
  /-- [s29] 원문: "위 각 가산세가 종류별로 구분되지 아니한 채 그 합계액인 73,790,939원이 기재되어 있을 뿐" -/
  f2 : .separation ∈ w.missing
  /-- [s30] 원문: "과세예고통지서 등에 의하더라도 이 사건 신고불성실가산세와 납부불성실가산세가 종류별로 구분기재되어 있지 아니하므로" -/
  f3 : ∀ k has, .priorDoc k has ∈ w.cureFacts → .separation ∉ has

theorem holding (w : World) (hf : Findings w) : (∀ c ∈ w.cureFacts, c = .ownKnowledge ∨ ∃ k has, c = .priorDoc k has) → Unlawful w := by
  intro h
  refine ⟨.separation, .separatePenalties .underReport .underPayment hf.f1.1 hf.f1.2 (by decide), Or.inl hf.f2, ?_⟩
  rintro ⟨c, hc, hx⟩
  rcases h c hc with rfl | ⟨k, has, rfl⟩
  · exact hx
  · exact hf.f3 k has hc hx.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalties := [.underReport, .underPayment]
    missing := [.separation]
    cureFacts := [.priorDoc .preNotice [.base, .basis]] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C2014Du44434
