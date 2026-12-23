import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2014-11-13 선고 2013도1228 (도로교통법위반·도로교통법위반(음주운전)[미성년자의 음주운전과 법정대리인의 채혈 동의 사건])

원문: precedent-kr `형사/대법원/대법원_2014-11-13_2013도1228.md` (sha256 `3fb3dd1d6c5a5bca…`).
문장 대장: `docs/dui44/ledger/2013도1228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2013Do1228

namespace I1

/-!
## 쟁점 2013도1228-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s15] 원문: "감정의뢰회보 등의 증거능력을 부정한 후 이 부분 공소사실에 관하여 무죄를 선고한 것은 옳고"

**미증명** (rule_gap): 무죄의 이유가 위법수집증거 배제(영장 없는 채혈로 얻은 감정의뢰회보의 증거능력 부정)와 자백 보강증거의 부재인데, 규칙에는 증거능력·보강법칙을 다루는 것이 없다. 판결문에는 운전 당시 농도가 기준치 이상이라고 단정할 수 없다는 판단 구절도, 법원이 인정한 농도도 없어 ¬ OverLimit w를 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로교통법(2011. 6. 8. 법률 제10790호로 개정되기 전의 것) 제44조 제1항" -/
  f1 : w.lawBefore = some 10790
  /-- [s12] 원문: "피고인이 2011. 2. 24. 02:30경 오토바이를 운전하여 가다가 교통사고를 일으키고" -/
  f2 : w.actDate = some 20110224
  /-- [s12] 원문: "피고인이 2011. 2. 24. 02:30경 오토바이를 운전하여 가다가 교통사고를 일으키고" -/
  f3 : w.operation = some .drove

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10790
    actDate := some 20110224
    operation := some .drove }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2013Do1228
