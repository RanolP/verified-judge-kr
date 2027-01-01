import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-11-26 선고 2019다276307 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2020-11-26_2019다276307.md` (sha256 `3bf10d06e3318f4a…`).
문장 대장: `docs/tort766/ledger/2019다276307.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da276307

namespace I2

/-!
## 쟁점 2019다276307-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s19] 원문: "피고의 소멸시효 항변을 받아들이지 않은 원심의 결론에, 상고이유 주장과 같이 자유심증주의의 한계를 벗어나 필요한 심리를 다하지 않거나 소멸시효에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: retrial_known
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들의 소가 위 헌법재판소 2014헌바148 등 결정 선고 전에 법원에 계속되어 있었으므로" -/
  f1 : w.pendingAtUnconst = true
  /-- [s18] 원문: "원고들이 그로부터 3년 이내에 이 사건 소를 제기하였음은 기록상 분명하므로" -/
  f2 : ∃ d c, w.acquittalFinalDate = some d ∧ w.claimDate = some c ∧ c ≤ addYears d 3
  /-- [s17] 원문: "수사과정에서 이루어진 가혹행위 등 위법행위로 인하여" -/
  f3 : w.illegalInvestigation = true
  /-- [s17] 원문: "원고들에게 긴급조치 제9호 위반의 범죄사실로 유죄판결이 선고되어 확정되었고" -/
  f4 : w.convicted = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고들의 이 사건 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해사건ㆍ조작의혹사건에서 공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구에 해당하고" -/
  a1 : w.pastHistory34

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w ∧ ShortInTime w := by
  obtain ⟨d, c, hd, hc, hle⟩ := hf.f2
  exact ⟨⟨Or.inl ha.a1, Or.inl hf.f1⟩, c, hc, not_done_of_unknown (fun e he => .retrial _ hf.f3 hf.f4 hd he) hle⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pendingAtUnconst := true
    acquittalFinalDate := some 20130815
    claimDate := some 20140101
    pastHistory34 := True
    illegalInvestigation := true
    convicted := true }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨20130815, 20140101, rfl, rfl, by decide⟩, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2019Da276307
