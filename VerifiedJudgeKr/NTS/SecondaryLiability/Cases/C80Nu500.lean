import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1981-03-24 선고 80누500 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-03-24_80누500.md` (sha256 `e87277401ed4a0e4…`).
문장 대장: `docs/nts39/ledger/80누500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C80Nu500

namespace I1

/-!
## 쟁점 80누500-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s19] 원문: "본건 제2차 납세부과처분은 부당하다 할 것이니 본건 부과처분의 취소를 명한 원심의 조치는 결론에 있어 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "갑종근로소득세의 원천징수의무자인 위 소외 회사에 부과될 것임이 기록상 분명하고" -/
  f1 : w.taxKind = .officialAssessed
  /-- [s19] 원문: "원고가 주식을 양수하고 또 주정배정을 받기 이전에 위 소외 회사에 동 원천세징수 의무가 발생하였거나 부과된 바 없음이 명백하므로" -/
  f2 : ∀ d, w.assessDate = some d → w.transferDate < d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "동 시행령 제22조(사업장별로 그 사업에 관한 모든 권리의무를 포괄적으로 승계한 자)의 규정취지에 비추어 위와 같은 사정으로써는 원고를 위 소외 회사의 제2차 납세의무자로서의 사업양수인으로 볼 수 없다 할 것이니" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable41 w := by
  apply not_liable41_of_not_timing
  intro h
  rcases h with ⟨_, d, hd, hle⟩ | ⟨_, hfx⟩
  · exact Nat.not_lt.mpr hle (hf.f2 d hd)
  · simp only [FixedBy, hf.f1] at hfx
    obtain ⟨d, hd, hle⟩ := hfx
    exact Nat.not_lt.mpr hle (hf.f2 d hd)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C80Nu500
