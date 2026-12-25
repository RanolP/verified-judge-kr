import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-03-12 선고 2013다14378 (손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2015-03-12_2013다14378.md` (sha256 `34219e31d5cbfe05…`).
문장 대장: `docs/copyright/ledger/2013다14378.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2013Da14378

namespace I1

/-!
## 쟁점 2013다14378-1 — 검증용(사후 검증)

법원의 결론: 의거관계 인정
[s13] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: reliance_presumption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "두 소설의 주제와 주변인물의 특성 및 일부 명칭 등의 표현에 유사성이 있는 점" -/
  f1 : w.similarityShownForReliance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "접하였을 구체적 가능성" -/
  a1 : w.accessOpportunity

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Reliance w := by
  exact .presumed ha.a1 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    similarityShownForReliance := True
    accessOpportunity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다14378-2 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s17] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 실질적 유사성이다. "중핵이 되는 … 상당 부분 창작성을 공유"가 곧 결론이고 어떤 인물·갈등·에피소드가 같은지의 사실이 없다. 빠진 사실: 두 작품에서 같은 인물·갈등·에피소드.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2013Da14378
