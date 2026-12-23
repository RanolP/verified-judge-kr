import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-07-25 선고 2013두1812 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-25_2013두1812.md` (sha256 `cfcdd79914162d80…`).
문장 대장: `docs/pit104/ledger/2013두1812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2013Du1812

namespace I1

/-!
## 쟁점 2013두1812-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s26] 원문: "원심의 이러한 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 주식이 중소기업의 주식 등에 해당하지 아니한다는 전제에서 위 세율보다 높은 다른 세율을 적용하여 한 이 사건 처분" -/
  f1 : w.applied = .shareGeneral
  /-- [s14] 원문: "2007. 7. 9. 소외 1 회사의 보통주 83,198주(이하 ‘이 사건 주식’이라고 한다)를 549,610,520원에 양도하였다" -/
  f2 : w.transferDate = some 20070709

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "소외 1 회사는 이 사건 주식의 양도일이 속한 사업연도의 직전 사업연도 종료일 당시 그 상시 근로자 수가 200명 미만으로서 중소기업에 해당하므로" -/
  a1 : w.sme

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Applies w := by
  rw [applies_shareGeneral hf.f1]
  exact not_shareGeneral_of_sme w ha.a1 (by simp [Before, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .shareGeneral
    transferDate := some 20070709
    sme := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2013Du1812
