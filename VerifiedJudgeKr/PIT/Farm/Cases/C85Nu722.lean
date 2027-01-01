import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1986-10-14 선고 85누722 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-10-14_85누722.md` (sha256 `01bd314841f5cad4…`).
문장 대장: `docs/farm69/ledger/85누722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C85Nu722

namespace I1

/-!
## 쟁점 85누722-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s11] 원문: "원심의 위와 같은 사실인정에 있어 거친 증거의 취사과정을 기록에 비추어 살펴보아도 거기에 소론과 같은 채증법칙을 어긴 위법을 찾아볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "소득세법 제5조 제6호 (라)목 소정의 8년이상 자경한 토지로서 농지세의 과세대상이 되는 토지" -/
  f1 : w.basis = .pit5d
  /-- [s27] 원문: "원고가 위 토지를 1967.12.27 취득하여 1980.12.17 양도한 사실" -/
  f2 : w.transferDate = some 19801217

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 토지는 원고가 이를 취득할 당시부터 양도시까지 화초와 채소류를 경작하는 농지로 이용되어 온 사실은 인정되나 위 농지를 원고 스스로 자경하였다고 볼 수 없다" -/
  a1 : w.spells = [{ tiller := .unknown, start := 19671227, stop := 19801217 }]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Requisite w := by
  refine not_requisite_of_not_years w (by simp [hf.f1]) (not_years_of_none w ?_)
  rw [ha.a1]
  intro s hs
  simp at hs
  subst hs
  simp [TillOk, TillerOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19801217
    spells := [{ tiller := .unknown, start := 19671227, stop := 19801217 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C85Nu722
