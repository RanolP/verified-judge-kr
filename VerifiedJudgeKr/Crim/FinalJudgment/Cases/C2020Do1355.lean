import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2020-05-14 선고 2020도1355 (성매매알선등행위의처벌에관한법률위반(성매매알선등))

원문: precedent-kr `형사/대법원/대법원_2020-05-14_2020도1355.md` (sha256 `1e07d3ccf17e62f1…`).
문장 대장: `docs/jeop326/ledger/2020도1355.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2020Do1355

namespace I1

/-!
## 쟁점 2020도1355-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "포괄일죄 관계에 있는지를 가려 그 확정판결의 기판력이 이 부분 공소사실에 미치는지를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 포괄일죄인지 실체적 경합범인지를 더 심리하라며 파기환송했고, 기판력이 미치는지의 결론을 내지 않았다. 원심의 포괄일죄 판단은 파기 사유이므로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "확정된 위 각 약식명령은 영업이 아닌 단순 성매매장소 제공행위 범행으로 처벌된 것이고" -/
  f1 : w.prior = some .summaryOrder
  /-- [s17] 원문: "확정된 위 각 약식명령" -/
  f2 : w.priorFinal = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .summaryOrder
    priorFinal := some true
    coherent := by simp [World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2020Do1355
