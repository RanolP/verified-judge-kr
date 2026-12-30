import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-09-25 선고 2024다286933 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2025-09-25_2024다286933.md` (sha256 `534c5615f4efd2ca…`).
문장 대장: `docs/minwage6/ledger/2024다286933.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2024Da286933

namespace I1

/-!
## 쟁점 2024다286933-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "퇴직 전 3개월 동안 피고가 수령한 임금이 최저임금에 미달하는지 여부를 심리하여"

**미증명** (court_undetermined): 원심이 인정한 평균임금이 최저임금액에 미치지 못함이 계산상 명백하다고 했으나(s28), 실제로 받은 임금이 미달하는지는 원심이 심리하라고 했다(s29). 비교한 2,336,886원은 이 법원이 산정 방법을 받아들이지 않은 금액이다(s23, s30). 어휘로도 비교할 수 없다. 1일 25,400원은 92일로 나눈 평균임금이지 소정근로일의 일급이 아니고, 실제 소정근로시간이나 총근로시간은 판결문에 없다(1일 8시간은 비교의 기준으로만 적었다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고는 원고들이 운영하는 미용실에서 2014. 4. 1.부터 2020. 6. 24.까지 근무하였는데" -/
  f1 : w.taxi = some false
  /-- [s28] 원문: "2020. 3. 25.부터 2020. 6. 24.까지 3개월" -/
  f2 : w.workFrom = some 20200325
  /-- [s28] 원문: "2020. 3. 25.부터 2020. 6. 24.까지 3개월" -/
  f3 : w.workTo = some 20200624
  /-- [s28] 원문: "2020년의 최저시급 8,590원" -/
  f4 : w.statedRate = some 8590

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraIs w .new ∧ RateIs w 8590 := by
  have _ := hf.f1
  have _ := hf.f4
  exact ⟨Or.inl ⟨_, hf.f2, by decide⟩, Or.inl ⟨_, _, hf.f2, hf.f3, by decide, by decide, rfl, rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false
    workFrom := some 20200325
    workTo := some 20200624
    statedRate := some 8590 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2024Da286933
