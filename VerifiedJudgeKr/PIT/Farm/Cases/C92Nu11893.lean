import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1993-07-13 선고 92누11893 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-13_92누11893.md` (sha256 `0aa03901f78bcc34…`).
문장 대장: `docs/farm69/ledger/92누11893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C92Nu11893

namespace I1

/-!
## 쟁점 92누11893-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s9] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [s8] 원문: "양도시인 1989.6.9.까지 소유한 사실" -/
  f2 : w.transferDate = some 19890609

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "1986년부터 양도시까지 약 4년 간 그 토지를 농지로 경작한 사실은 인정되지만, 원고가 이 사건 토지를 양도할 때까지 8년 이상 자경하였음을 인정할 증거가 없다" -/
  a1 : ∃ t, w.spells = [{ tiller := t, start := 19860000, stop := 19890609 }]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Requisite w := by
  obtain ⟨t, h⟩ := ha.a1
  refine not_requisite_of_not_years w (by simp [hf.f1]) (not_years_of_total_lt w ?_)
  rw [h]
  cases t <;> decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19890609
    spells := [{ tiller := .unknown, start := 19860000, stop := 19890609 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C92Nu11893
