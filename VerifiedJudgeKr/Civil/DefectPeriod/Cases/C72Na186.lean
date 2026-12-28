import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 서울고등법원 1973-08-24 선고 72나186 (손해배상청구사건)

원문: precedent-kr `민사/하급심/서울고등법원_1973-08-24_72나186.md` (sha256 `51aa443f9e4f6f04…`).
문장 대장: `docs/sale573/ledger/72나186.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C72Na186

namespace I1

/-!
## 쟁점 72나186-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s71] 원문: "에 제출된 사실은 기록에 의하여 명백하므로 이점에 대한 주장은 이유없"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "매수한 위 토지의 1부 지분인 2,163분지 597" -/
  f1 : w.basis = some .partialRight
  /-- [s29] 원문: "위 노창환은 피고들이 정당한 소유자로만 알고" -/
  f2 : w.goodFaith = some true
  /-- [s71] 원문: "법원에 1971.9.24.에 제출된 사실은 기록에 의하여 명백하므로" -/
  f3 : w.sued = onDay 19710924

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s70] 원문: "에서 국가승소판결이 확정된 날이 위에서 본 바와 같이 1971.6.8.이고" -/
  a1 : w.certain.notBefore = some 19710608

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Timely w := by
  refine ⟨19710608, 19710924, 12, ?_, by decide, Or.inr ?_, ?_, by decide⟩
  · simp [StartFrom, hf.f1, hf.f2, ha.a1]
  · simp [hf.f3, onDay]
  · simp [AtLeast, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .partialRight
    goodFaith := some true
    sued := onDay 19710924
    certain := ⟨some 19710608, none⟩ }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C72Na186
