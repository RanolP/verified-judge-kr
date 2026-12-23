import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-03-23 선고 92누7818 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-03-23_92누7818.md` (sha256 `7046792f985d366d…`).
문장 대장: `docs/pit96/ledger/92누7818.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu7818

namespace I1

/-!
## 쟁점 92누7818-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "기록에 비추어 원심의 판단은 옳게 수긍이 되고 거기에 지적하는 바와 같은 법리의 오해나 채증법칙을 어긴 위법이 없다"

**미증명** (no_facts): 판결문에 취득일·양도일이 없고(원심이 '판시와 같은 사실'을 확정했다고만 한다) 적용 법률의 표기도 없어 기준시가 원칙 시기(StdEra, EraB)를 세울 수 없다. 과세관청이 실지거래가액으로 과세했다는 구절도 없다(w.assessed). 그래서 Lawful w도 DealKind w도 증명하지 못했다. 투기성 없는 거래로 제외되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고의 이 사건 토지의 양도행위" -/
  f1 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법시행령 (1990.12.31.대통령령 제13194호로 개정되기 전의 것)제170조 제4항" -/
  f2 : w.decreeBefore = some 13194

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고의 이 사건 토지의 양도행위가 부동산을 취득한 후 1년이내에 양도한 경우로서" -/
  a1 : WithinYear w
  /-- [s10] 원문: "이 사건 토지의 양도행위를 명백히 투기성이 없는 것으로 보아 실지거래가액의 적용에서 제외시켜 주어야 할 경우로 볼 것은 아니라고 판단하였는바, 기록에 비추어 원심의 판단은 옳게 수긍이 되고" -/
  a2 : ¬ w.nonSpeculative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : WithinYear w ∧ ¬ DealExcluded w := by
  exact ⟨ha.a1, fun h => ha.a2 h.2.2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19900101
    transferDate := some 19900601
    decreeBefore := some 13194 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19900101, 19900601, rfl, rfl, by decide, by decide⟩, fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C92Nu7818
