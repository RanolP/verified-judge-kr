import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1983-07-26 선고 82누420 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-26_82누420.md` (sha256 `c64101804c5cb01c…`).
문장 대장: `docs/ntc9/ledger/82누420.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C82Nu420

namespace I1

/-!
## 쟁점 82누420-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s21] 원문: "이 과세처분의 하자가 치유되었다고 보기 어렵다고 판시한 조치는 정당하여"

이 판결이 스스로 세운 법리로 증명함: late_supply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "그 납세고지서에 과세표준, 세율, 세액의 산출근거 등을 기재하지 않고 이를 발부하였다가" -/
  f1 : .basis ∈ w.missing
  /-- [s18] 원문: "소송계속중인 1982.5.22에 이르러 이 사건 과세처분의 각 과세표준, 세율, 세액의 산출근거를 기재한 납세고지서를 다시 원고에게 송달하였다" -/
  f2 : .lateSupply ∈ w.cureFacts
  /-- [s18] 원문: "1978.7.5 같은해 7.8, 같은해 8.17" -/
  f3 : ∃ d, w.noticeDate = some d ∧ d ≤ 19780817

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
    noticeDate := some 19780817 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C82Nu420
