import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-12-12 선고 88누9909 (납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-12_88누9909.md` (sha256 `45592c8114a8f4d6…`).
문장 대장: `docs/nts39/ledger/88누9909.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C88Nu9909

namespace I1

/-!
## 쟁점 88누9909-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s14] 원문: "원고가 위 소외회사의 과점주주임을 전제로 한 피고의 이 사건 과세처분이 위법하다고 판단하였는 바, 기록에 의하여 살펴보면 원심의 위 사실인정과 판단은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고를 주주로 등재하였을 뿐인 사실" -/
  f1 : w.role = .shareholder
  /-- [s14] 원문: "주주명부에 등재되어 있으며" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "상법상 설립요건을 갖추기 위하여 형식상 정관에 그들의 처와 원고를 위 소외회사의 발기인으로 등재함과 아울러 원고를 주주로 등재하였을 뿐인 사실 및 원고는 1977.8.17.부터 소외 동산유지공업주식회사의 사원으로 근무하여 오고있을 뿐 위 소외 회사의 주식을 인수하지도 아니하였고 그 경영에 참여하지도 아니한 사실" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f2 x hx hs, ha.a1 x hx hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C88Nu9909
