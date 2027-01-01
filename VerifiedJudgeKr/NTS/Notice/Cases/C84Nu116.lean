import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1984-05-09 선고 84누116 (물품세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-05-09_84누116.md` (sha256 `cda6e8de44e04433…`).
문장 대장: `docs/ntc9/ledger/84누116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C84Nu116

namespace I1

/-!
## 쟁점 84누116-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s14] 원문: "이건 부과처분은 위법하다 하여 취소를 명한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: omission_unlawful, own_knowledge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 물품세 납세고지서에 세액의 산출근거가 기재되지 아니한 사실을 확정한 후" -/
  f1 : .basis ∈ w.missing
  /-- [s14] 원문: "이 사건 물품세 납세고지서" -/
  f2 : w.tax = some .commodity

theorem holding (w : World) (hf : Findings w) : (∀ c ∈ w.cureFacts, c = .ownKnowledge ∨ c = .lateSupply) → Unlawful w := by
  intro h
  refine ⟨.basis, .core .basis (by decide) (fun _ hb => by simp [BasisOmissible, hf.f2] at hb), Or.inl hf.f1, ?_⟩
  rintro ⟨c, hc, hx⟩
  rcases h c hc with rfl | rfl <;> exact hx

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    missing := [.basis]
    tax := some .commodity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C84Nu116
