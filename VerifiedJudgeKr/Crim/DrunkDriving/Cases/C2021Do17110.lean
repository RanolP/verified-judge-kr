import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2022-02-24 선고 2021도17110 (도로교통법위반(음주운전)·도로교통법위반(무면허운전))

원문: precedent-kr `형사/대법원/대법원_2022-02-24_2021도17110.md` (sha256 `d28039e033d49d4e…`).
문장 대장: `docs/dui44/ledger/2021도17110.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2021Do17110

namespace I1

/-!
## 쟁점 2021도17110-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "원심으로서는 도로교통법 제148조의2 제1항 중 제44조 제1항을 2회 이상 위반한 사람에 관한 부분의 위헌 여부 또는 그 적용에 따른 위헌적 결과를 피하기 위한 공소장 변경절차 등의 필요 유무 등에 관하여 심리·판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 원심이 적용한 2020년 판 제148조의2 제1항 중 '제44조 제1항을 2회 이상 위반한 사람' 부분이 2021. 11. 25. 위헌결정의 심판대상은 아니지만 같은 이유로 비례원칙에 어긋날 수 있다고만 하고, 위헌 여부나 공소장 변경 필요 유무를 심리하라고 파기환송했다. 가중처벌 조항의 효력도 죄의 성립도 결론을 내지 않았다. 음주운전의 행위일(s29·s30을 이어 읽으면 2021. 5. 5.)을 한 문장으로 말하는 구절이 없고, 차의 종류는 공소사실 요지(s23)에만 있으며, 혈중알코올농도와 위반 전력 횟수를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원심이 피고인에 대하여 적용한 도로교통법 제148조의2 제1항 중 제44조 제1항을 2회 이상 위반한 사람에 관한 부분" -/
  f1 : w.repeatPart = some .drunkAfterDrunk
  /-- [s30] 원문: "같은 날 15:17경 위 식당 앞 도로에서 자신의 거주지로 가기 위하여 창원시 (주소 3 생략)에 있는 ‘□□□ □□ □□’ 앞 도로까지 제2 무면허운전을 하였다" -/
  f2 : w.operation = some .drove
  /-- [s30] 원문: "위 식당 앞 도로에서 자신의 거주지로 가기 위하여 창원시 (주소 3 생략)에 있는 ‘□□□ □□ □□’ 앞 도로까지" -/
  f3 : w.place = some .road

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    repeatPart := some .drunkAfterDrunk
    operation := some .drove
    place := some .road }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2021Do17110
