import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2016-11-09 선고 2013두23317 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2016-11-09_2013두23317.md` (sha256 `12404e7934047ba4…`).
문장 대장: `docs/nts14/ledger/2013두23317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2013Du23317

namespace I1

/-!
## 쟁점 2013두23317-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s13] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 실질과세의 원칙이나 대한민국과 아일랜드 간의 소득 및 양도소득에 대한 조세의 이중과세회피와 탈세방지를 위한 협약 제11조 등의 해석·적용에 관한 법리를 오해한 위법이 없다"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "아일랜드에 설립된 소외 1 회사" -/
  f1 : .holder ∈ w.titled

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이러한 형식과 실질의 괴리가 조세회피의 목적에서 비롯된 것으로 볼 수 있다" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두23317-2 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s21] 원문: "정당한 사유에 관한 법리를 오해한 위법이 없다"

**미증명** (rule_gap): 원천징수의무자가 실질 귀속자를 알 수 없었던 정당한 사유가 있는지가 다툼이다. 이사 겸직·재무보고 사실에서 "알 수 있었다"를 끌어내는 규칙이 없고, 그 판단 하나가 곧 결론이다. 겸직·보고 사실은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "소외 2 회사의 대리인으로서 각종 약정서에 서명하였던" -/
  f1 : .behind ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2013Du23317
