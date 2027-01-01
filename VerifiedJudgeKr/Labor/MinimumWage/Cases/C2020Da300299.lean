import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-12-26 선고 2020다300299 (손해배상(기)[포괄임금계약의 최저임금법 위반 여부를 판단하는 방법이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-12-26_2020다300299.md` (sha256 `adcc31007ba93b98…`).
문장 대장: `docs/minwage6/ledger/2020다300299.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2020Da300299

namespace I1

/-!
## 쟁점 2020다300299-1 — 보정용

법원의 결론: 최저임금액에 미달하지 않는다
[s39] 원문: "앞서 본 산식에 따라 산정한 비교대상 시급은 7,801원으로서 2018년 최저임금인 7,530원에 미달하지 않는다"

이 판결이 스스로 세운 법리로 증명함: lump_sum
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "월급여 290만 원에 ‘월 174시간의 기준근로시간, 월 35시간의 유급 주휴시간, 월 237.5시간의 연장·야간근로시간[연장근로시간 155시간(그중 10시간은 야간근로시간)에 가산율을 반영한 시간" -/
  f1 : ∀ l, w.wage = some (.lump l) → l = ⟨2900000, 10440, 2100, 14250⟩
  /-- [s9] 원문: "2018. 5. 21. 리프트를 이용한 화물 운반 작업 도중 몸이 리프트와 바닥 난간 사이에 끼이는 사고(이하 ‘이 사건 사고’라 한다)를 당하여 같은 날 사망하였다" -/
  f3 : w.workTo = some 20180521
  /-- [s39] 원문: "2018년 최저임금인 7,530원" -/
  f4 : w.statedRate = some 7530

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "기본임금과 법정수당을 모두 포함한 일정한 금액을 월급여액으로 정한 것" -/
  a1 : ∃ l, w.wage = some (.lump l)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MeetsMin w := by
  obtain ⟨l, h⟩ := ha.a1
  have e := hf.f1 l h
  subst e
  exact ⟨by simp [h], _, .old, _, h, Or.inl ⟨_, hf.f3, by decide⟩, Or.inr hf.f4, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wage := some (.lump ⟨2900000, 10440, 2100, 14250⟩)
    workTo := some 20180521
    statedRate := some 7530 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, rfl, rfl⟩, ⟨_, rfl⟩⟩
  intro l h
  simp [model, World.base] at h
  exact h.symm

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2020Da300299
