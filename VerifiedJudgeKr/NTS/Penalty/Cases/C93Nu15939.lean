import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1993-11-23 선고 93누15939 (가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-11-23_93누15939.md` (sha256 `59c90bcbd510f34d…`).
문장 대장: `docs/nts48/ledger/93누15939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C93Nu15939

namespace I1

/-!
## 쟁점 93누15939-1 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s8] 원문: "취득세 자진신고납부의무의 해태를 탓할 수 없는 정당한 사유가 있다고 볼 수 없다"

**미증명** (rule_gap): 다툼: 세무공무원의 잘못된 안내를 믿은 것이 정당한 사유인가. 사실과 "명백" 판단은 옮겼으나, "명백하면 그 사유만으로는 안 된다"를 일반 법리로 적은 문장은 이 판결을 인용한 뒤의 판결(96누15404)에 있다. 이 판결 s8은 사안 적용이라 이것을 법리로 삼아 증명하면 순환이다. 선행 85누660도 사안 적용 문장이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "담당공무원으로부터 일반세율이 적용된다는 설명과 함께 일반세율에 의하여 산출된 세액을 기재한 취득세납부서를 교부받아 그 세액을 납부" -/
  f1 : w.advisedByOfficial = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "관계법령에 어긋나는 것임이 명백하다" -/
  a1 : w.adviceClearlyContrary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    advisedByOfficial := true
    adviceClearlyContrary := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Penalty.Cases.C93Nu15939
