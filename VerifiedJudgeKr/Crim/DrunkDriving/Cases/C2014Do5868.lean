import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2014-07-10 선고 2014도5868 (도로교통법위반(무면허운전)·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2014-07-10_2014도5868.md` (sha256 `09777908f0a3d7bd…`).
문장 대장: `docs/dui44/ledger/2014도5868.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2014Do5868

namespace I1

/-!
## 쟁점 2014도5868-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s9] 원문: "이 사건 법률조항을 적용한 후 다시 형법 제35조에 의하여 누범가중을 한 조치는 정당하고"

**미증명** (no_facts): 판결문은 제148조의2 제1항 제1호를 적용한 뒤 형법 제35조의 누범가중을 하는 것이 일사부재리·이중처벌금지에 반하지 않는다는 법리 판단만 적었다. 행위일, 위반 전력 횟수, 운전 사실, 혈중알코올농도를 말하는 문장이 없어 Repeat w(RepeatSubject w, DrunkDriving w)의 전제가 하나도 없다. 누범가중과 이중처벌의 관계는 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제148조의2 제1항 제1호" -/
  f3 : w.penalty = some .art148_2

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art148_2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2014Do5868
