import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2002-11-13 선고 2001두1543 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-13_2001두1543.md` (sha256 `ba3cd7cc88cb53ca…`).
문장 대장: `docs/ntc9/ledger/2001두1543.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2001Du1543

namespace I2

/-!
## 쟁점 2001두1543-2 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s17] 원문: "이 사건 납세고지는 위법함을 면치 못한다"

이 판결이 스스로 세운 법리로 증명함: own_knowledge, separate, separate_surtax
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "법인세와 특별부가세의 세액과 과세표준을" -/
  f1 : w.tax = some .corporate
  /-- [s17] 원문: "법인세와 특별부가세의 세액과 과세표준을" -/
  f2 : w.surtaxTogether = true
  /-- [s17] 원문: "세목별 구분없이 일괄하여 기재하고" -/
  f3 : .separation ∈ w.missing
  /-- [s17] 원문: "그 세율도 기재하지 아니한" -/
  f4 : .rate ∈ w.missing

theorem holding (w : World) (hf : Findings w) : (∀ c ∈ w.cureFacts, c = .ownKnowledge) → Unlawful w := by
  intro h
  refine ⟨.separation, .separateSurtax hf.f1 hf.f2, Or.inl hf.f3, ?_⟩
  rintro ⟨c, hc, hx⟩
  rw [h c hc] at hx
  exact hx

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corporate
    surtaxTogether := true
    missing := [.separation, .rate] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C2001Du1543
