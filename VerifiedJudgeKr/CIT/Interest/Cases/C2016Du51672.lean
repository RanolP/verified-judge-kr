import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2017-01-25 선고 2016두51672 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-01-25_2016두51672.md` (sha256 `5a52cfa96c284390…`).
문장 대장: `docs/cit28/ledger/2016두51672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2016Du51672

namespace I1

/-!
## 쟁점 2016두51672-1 — 검증용(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s15] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 업무 미사용·사용 제한 없음·정당한 사유 없음의 판단은 있으나, 유예기간이 지났다는 인정·판단 구절도, 취득일과 사업연도도 없다(s1-s18 전부 확인).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "업무에 직접 사용" -/
  f1 : w.ground = .unused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "파산채무자 회사의 업무에 직접 사용되었다고 볼 수는 없다" -/
  a1 : ¬ w.directlyUsed
  /-- [s14] 원문: "이 사건 토지에 관하여 기존 도시계획에 따른 도시계획시설 조성사업의 시행을 금지하거나 제한하는 효력이 있는 것이 아닌" -/
  a2 : w.restriction = none
  /-- [s14] 원문: "업무에 직접 사용하지 못한 주된 이유는 사업부진으로 개발비용을 조달하지 못한 채" -/
  a3 : ¬ w.justified

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.directlyUsed ∧ ¬ Restricted w ∧ ¬ w.justified := by
  exact ⟨ha.a1, fun h => by have := h.1; simp [ha.a2] at this, ha.a3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .unused
    directlyUsed := False
    restriction := none
    justified := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2016Du51672
