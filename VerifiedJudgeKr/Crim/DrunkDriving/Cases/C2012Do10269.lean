import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2012-11-29 선고 2012도10269 (도로교통법위반(음주운전)·도로교통법위반(무면허운전))

원문: precedent-kr `형사/대법원/대법원_2012-11-29_2012도10269.md` (sha256 `ab36442da669d232…`).
문장 대장: `docs/dui44/ledger/2012도10269.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2012Do10269

namespace I1

/-!
## 쟁점 2012도10269-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s13] 원문: "이와 다른 주장을 내세우는 나머지 상고이유 주장은 모두 받아들일 수 없다"

**미증명** (no_facts): 판결문은 가중처벌 조항의 위반 전력에 개정법 시행 전의 전과와 실효·사면된 전과가 포함된다는 법리만 말하고 상고를 기각했다. 이 사건 운전일, 음주운전 전력의 횟수, 이번 운전의 농도·차·장소에 관한 인정사실 구절이 없어 RepeatSubject w도 Repeat w도 증명되지 않는다. 적용 법이 "법률 제10790호로 개정되어 2011. 12. 9. 시행된 것"이라는 표기(s11)는 법령 문장이고 World에 개정 후 법의 표기를 담는 필드가 없다(lawBefore는 "개정되기 전의 것" 표기만 받는다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "도로교통법 제44조 제1항, 제148조의2 제1항 제1호" -/
  f2 : w.penalty = some .art148_2

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art148_2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2012Do10269
