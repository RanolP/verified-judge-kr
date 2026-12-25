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

**미증명** (rule_gap): 치유 여부가 다투어졌다. 법리는 "불복 여부 결정과 불복신청에 편의를 줄 수 있는 상당한 기간 안"의 보완만 허용하는데, 소송 계속 중 보완이 그 기간을 지났다는 것은 이 사건에 대한 적용 판단이라 규칙으로 옮기지 않았다. 기재 누락까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "납세고지서에 세액산출 근거를 기재하지 아니한 사실을 인정할 수 있으나" -/
  f1 : .basis ∈ w.missing
  /-- [s9] 원문: "이 사건 소송이 계류중인 1982.11.13 세액산출근거의 통지가 있었다고 하여" -/
  f2 : w.suppliedDuringSuit = true
  /-- [s7] 원문: "부과처분후인 1982.11.13 원고에게 세액산출근거를 통지한 사실" -/
  f3 : ∃ d, w.noticeDate = some d ∧ d ≤ 19821113

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Required w .basis ∧ .basis ∈ w.missing := by
  refine ⟨.core .basis (by decide) (fun _ h => ?_), hf.f1⟩
  obtain ⟨_, d, _, hd, _, hlate, _⟩ := h
  obtain ⟨d', hd', hle⟩ := hf.f3
  rw [hd'] at hd
  cases hd
  exact absurd (Nat.le_trans hlate hle) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suppliedDuringSuit := true
    missing := [.basis]
    noticeDate := some 19821113 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C83Nu393
