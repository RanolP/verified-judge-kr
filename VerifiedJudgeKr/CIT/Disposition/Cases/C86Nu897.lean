import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1987-03-24 선고 86누897 (갑종근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_86누897.md` (sha256 `08a76927996521e5…`).
문장 대장: `docs/cit67/ledger/86누897.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C86Nu897

namespace I1

/-!
## 쟁점 86누897-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s8] 원문: "원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: omitted_sales
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 매출누락분에 대한 타일 매입비" -/
  f1 : w.booking = some .omittedSales

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고법인의 자금으로 매입한 것이 아니라는 취지의 소론 원고주장에 부합하는 증거들을 각 배척한 다음" -/
  a1 : ¬ w.retained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Outflowed w ∧ ¬ w.retained := by
  refine ⟨?_, ha.a1⟩
  simp [Outflowed, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .omittedSales }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C86Nu897
