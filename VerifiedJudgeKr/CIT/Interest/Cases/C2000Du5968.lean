import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2002-12-10 선고 2000두5968 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-12-10_2000두5968.md` (sha256 `9836bf82cb1b9d30…`).
문장 대장: `docs/cit28/ledger/2000두5968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2000Du5968

namespace I1

/-!
## 쟁점 2000두5968-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s15] 원문: "원심의 판단 잘못은 판결 결과에 아무런 영향이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "회원제 골프장업 사업계획승인" -/
  f1 : w.ground = .golf
  /-- [s19] 원문: "그 부지면적의 제한 등에 관하여 규정하게 된 같은법시행령(1994. 6. 17. 대통령령 제14284호로 전문 개정된 것) 제9조 [별표 3] 및 같은법시행규칙(1994. 6. 17. 문화체육부령 제12호로 전문 개정된 것) 제8조 [별표 4]의 각 관계 규정에서도 여전히 최소한 확보하여야 하는 부지면적에 대하여 규정되어 있지 아니한 점" -/
  f2 : w.noMinimumAreaRule = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고는 골프장업을 주업으로 보는 데 필요한 구분경리의 요건을 갖추지 못하였다" -/
  a1 : ¬ w.mainLine

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RealtyBody w ∧ ¬ MandatoryArea w := by
  exact ⟨by simp [RealtyBody, hf.f1, ha.a1], by simp [MandatoryArea, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .golf
    noMinimumAreaRule := true
    mainLine := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2000Du5968
