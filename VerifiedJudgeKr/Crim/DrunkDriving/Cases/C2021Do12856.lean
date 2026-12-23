import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2022-01-13 선고 2021도12856 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2022-01-13_2021도12856.md` (sha256 `aa09deec7e4fdaec…`).
문장 대장: `docs/dui44/ledger/2021도12856.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2021Do12856

namespace I1

/-!
## 쟁점 2021도12856-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s13] 원문: "무죄를 선고한 결론은 정당하다"

**미증명** (vocab_gap): RepeatVoid w에는 Era16037 w가 필요하고, 규칙(byVersion)은 행위일을 먼저 본다. 이 판결문에서 행위일(2020. 3. 26.)은 공소사실 요지(s9)에만 있고, 법원은 무죄를 수긍했을 뿐 그 운전을 인정하지 않았다. 공소사실은 인정사실의 출처가 될 수 없어 w.actDate를 옮기지 못했고, 날짜가 판결문에 적혀 있으므로 w.actDate = none(판결문 전체에 표기 없음)이라고도 할 수 없다. World에는 '공소가 제기된 행위일'을 담는 필드가 없다. 행위일을 없는 것으로 보든 공소사실의 날짜로 보든 RepeatVoid w가 나온다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로교통법(2020. 6. 9. 법률 제17371호로 개정되기 전의 것) 제44조 제1항, 제148조의2 제1항" -/
  f1 : w.lawBefore = some 17371
  /-- [s13] 원문: "구 도로교통법 제148조의2 제1항, 제44조 제1항이 적용되어 공소가 제기된 이 사건" -/
  f2 : w.repeatPart = some .drunkAfterDrunk

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (w.actDate = none ∨ w.actDate = some 20200326) → RepeatVoid w := by
  intro h
  refine Or.inl ⟨?_, hf.f2⟩
  rcases h with h | h <;> simp [Era16037, byVersion, h, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 17371
    repeatPart := some .drunkAfterDrunk }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2021Do12856
