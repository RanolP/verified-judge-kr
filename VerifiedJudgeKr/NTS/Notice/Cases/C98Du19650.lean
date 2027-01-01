import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2000-03-10 선고 98두19650 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-03-10_98두19650.md` (sha256 `73d158dd468fb524…`).
문장 대장: `docs/ntc9/ledger/98두19650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C98Du19650

namespace I1

/-!
## 쟁점 98두19650-1 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s11] 원문: "이 사건 납세고지는 위법하다고 할 수밖에 없다"

이 판결이 스스로 세운 법리로 증명함: per_person_heirs, share_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "상속세 1,021,622,480원을 원고들에게 부과·고지한 사실" -/
  f1 : w.tax = some .inheritance
  /-- [s7] 원문: "그의 처인 원고 1, 자녀들인 나머지 원고들이 그 상속인이 되었고" -/
  f2 : w.coHeirs = true
  /-- [s11] 원문: "이에 따라 원고별로 나누어진 세액이 기재되지 아니한" -/
  f3 : .perPerson ∈ w.missing

theorem holding (w : World) (hf : Findings w) : (∀ c ∈ w.cureFacts, ∃ b, c = .heirList false b) → Unlawful w := by
  intro h
  refine ⟨.perPerson, .heirs hf.f1 hf.f2, Or.inl hf.f3, ?_⟩
  rintro ⟨c, hc, hx⟩
  obtain ⟨b, rfl⟩ := h c hc
  exact absurd hx.2.1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    coHeirs := true
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C98Du19650
