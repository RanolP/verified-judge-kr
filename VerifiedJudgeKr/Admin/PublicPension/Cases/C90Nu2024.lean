import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1990-08-14 선고 90누2024 (퇴직급여금청구기각처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-08-14_90누2024.md` (sha256 `df39eafb11e97807…`).
문장 대장: `docs/opens65/ledger/90누2024.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C90Nu2024

namespace I1

/-!
## 쟁점 90누2024-1 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s10] 원문: "위 청구당시에 이미 소멸시효가 완성되었다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: nullity_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1983.11.15. 파면처분을 받고도" -/
  f1 : w.exit = some (.actual 19831115)
  /-- [s10] 원문: "퇴직급여청구를 하지 아니하고 있다가 1989.5.22. 비로소 그 청구를 한 이 사건에 대하여 비록 원고가 1987.3.25 그 파면처분무효확인청구의 소를 제기하였다" -/
  f2 : w.acts = some [.expulsionNullitySuit 19870325, .claim 19890522]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "파면처분을 받고도 퇴직급여청구를 하지 아니하고 있다가" -/
  a1 : w.right = some (.abstract .onExit)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  refine ⟨19831115, by simp [AccruedOn, ha.a1, hf.f1, Exit.date], _, hf.f2, Or.inl ⟨.claim 19890522, by simp, _, rfl⟩, ?_⟩
  simp [Act.exerciseDate, Late, fiveYearsAfter]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exit := some (.actual 19831115)
    acts := some [.expulsionNullitySuit 19870325, .claim 19890522]
    right := some (.abstract .onExit) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C90Nu2024
