import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2018-12-27 선고 2018도6870 (사서명위조·위조사서명행사·도로교통법위반(음주운전)·도로교통법위반(무면허운전)·주민등록법위반)

원문: precedent-kr `형사/대법원/대법원_2018-12-27_2018도6870.md` (sha256 `4eab7df011843aa5…`).
문장 대장: `docs/dui44/ledger/2018도6870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2018Do6870

namespace I1

/-!
## 쟁점 2018도6870-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s19] 원문: "이 부분 공소사실 기재 음주운전 행위에 대하여는 이 사건 조항을 적용하여야 한다"

**미증명** (no_facts): 행위일을 말하는 인정사실 구절이 없다. 운전 일시(2016. 10. 9.)·농도·차종은 공소사실 요지(s15)에만 적혀 있어 전제로 쓸 수 없고, 판결문에 행위일이 적혀 있기는 하므로 actDate = none도 둘 수 없다. 행위일을 모르면 byVersion이 구법 표기(제16037호 개정 전)로 넘어가지 못해 Era2011 w를 정할 수 없고, 그래서 RepeatSubject w도 증명되지 않는다. 이번 음주운전(DrunkDriving w)의 인정사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도로교통법(2018. 12. 24. 법률 제16037호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 16037
  /-- [s19] 원문: "피고인이 이 부분 공소사실 기재 음주운전 행위 당시 이미 음주운전 금지규정을 2회 위반하였다고 볼 수 있어" -/
  f2 : w.priorDrunk = some 2

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ n, w.priorDrunk = some n ∧ 2 ≤ n := by
  exact ⟨2, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16037
    priorDrunk := some 2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2018Do6870
