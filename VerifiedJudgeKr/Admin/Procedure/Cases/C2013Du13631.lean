import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2013-11-14 선고 2013두13631 (별도보상적용 제외처분 무효확인 등)

원문: precedent-kr `일반행정/대법원/대법원_2013-11-14_2013두13631.md` (sha256 `a1f99412122994d0…`).
문장 대장: `docs/admproc21/ledger/2013두13631.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2013Du13631

namespace I1

/-!
## 쟁점 2013두13631-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s16] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (other): 순환: 처분의 성질상 의견진술이 곤란·불필요한지, 다른 법률에 특별한 절차가 있는지(상고이유 제2점), 평가설명회 등을 의견제출 기회로 볼 수 있는지(제3점)가 모두 다툼이고 그 결론을 받지 않는다. 사전통지·의견제출을 하지 않았다는 말도 '절차를 결여한 것으로 위법하다'는 결론 문구로만 나온다. 처분일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "입원료 가산 및 별도 보상 적용 제외 통보" -/
  f1 : w.act = .other
  /-- [s13] 원문: "원고들이 피고로부터 받은 입원료 가산 및 별도 보상 적용 제외 통보" -/
  f2 : w.person = .addressee
  /-- [s13] 원문: "입원료 가산 및 별도 보상 적용 제외 통보" -/
  f3 : w.subject = .general

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "입원료 가산 및 별도 보상 규정을 적용받지 못하게 되므로, 결국 위 통보는 해당 요양기관의 권리 또는 법률상 이익에 직접적인 영향을 미치는" -/
  a1 : w.otherAdverse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1, ha.a1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .other
    otherAdverse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2013Du13631
