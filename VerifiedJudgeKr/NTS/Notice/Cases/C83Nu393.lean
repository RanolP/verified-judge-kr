import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1984-04-10 선고 83누393 (재산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-10_83누393.md` (sha256 `8da3e0fb8f847251…`).
문장 대장: `docs/ntc9/ledger/83누393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C83Nu393

namespace I1

/-!
## 쟁점 83누393-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s10] 원문: "과세처분의 하자의 치유에 관한 법리를 오해하여 판결의 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: late_supply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "납세고지서에 세액산출 근거를 기재하지 아니한 사실을 인정할 수 있으나" -/
  f1 : .basis ∈ w.missing
  /-- [s9] 원문: "이 사건 소송이 계류중인 1982.11.13 세액산출근거의 통지가 있었다고 하여" -/
  f2 : .lateSupply ∈ w.cureFacts
  /-- [s7] 원문: "부과처분후인 1982.11.13 원고에게 세액산출근거를 통지한 사실" -/
  f3 : ∃ d, w.noticeDate = some d ∧ d ≤ 19821113

theorem holding (w : World) (hf : Findings w) : (∀ c ∈ w.cureFacts, c = .lateSupply) → Unlawful w := by
  intro h
  refine ⟨.basis, .core .basis (by decide) (fun _ hb => ?_), Or.inl hf.f1, ?_⟩
  · obtain ⟨_, d, _, hd, _, hlate, _⟩ := hb
    obtain ⟨d', hd', hle⟩ := hf.f3
    rw [hd'] at hd
    cases hd
    exact absurd (Nat.le_trans hlate hle) (by decide)
  · rintro ⟨c, hc, hx⟩
    rw [h c hc] at hx
    exact hx

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cureFacts := [.lateSupply]
    missing := [.basis]
    noticeDate := some 19821113 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C83Nu393
