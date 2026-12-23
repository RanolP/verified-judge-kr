import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-12-07 선고 90누3942 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-07_90누3942.md` (sha256 `3d41492a0b754303…`).
문장 대장: `docs/gift45/ledger/90누3942.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu3942

namespace I1

/-!
## 쟁점 90누3942-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심판결은 상속세법 제32조의2의 해석에 그르쳐 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 원심이 회피 대상 조세를 모든 세목으로 본 것이 제32조의2의 해석을 그르친 것이라며 증여의제 부분을 파기환송했을 뿐(s10, s15), 증여세를 회피할 목적이 있었는지와 증여의제 성립 여부를 스스로 판단하지 않았다. 원심의 '조세회피의 목적이 없었다는 자료도 없으므로'는 파기된 판단이고 목적이 있다는 적극적 인정도 아니어서 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "토지 50필지 합계 24,016평을 매수하여" -/
  f3 : w.asset = .land
  /-- [s9] 원문: "동 소외인 등 명의로 소유권이전등기를 경료받았다는 사실" -/
  f4 : w.record = .landRegistry
  /-- [s9] 원문: "소외 1, 소외 2 등과 명의신탁의 합의를 하고" -/
  f5 : w.consent = some true
  /-- [s9] 원문: "1987.6월경부터 1988.2월경까지의 사이에 경북 영일군 일원에서 토지 50필지 합계 24,016평을 매수하여 소외 1, 소외 2 등과 명의신탁의 합의를 하고 동 소외인 등 명의로 소유권이전등기를 경료받았다는 사실" -/
  f6 : ∃ d, w.regDate = some d ∧ 19870101 ≤ d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 1987.6월경부터 1988.2월경까지의 사이에 경북 영일군 일원에서 토지 50필지 합계 24,016평을 매수하여 소외 1, 소외 2 등과 명의신탁의 합의를 하고" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ Recorded w ∧ w.ownerDiffers := by
  obtain ⟨d, hd, hge⟩ := hf.f6
  refine ⟨?_, ?_, ha.a1⟩
  · simp only [Has, hf.f1, hf.f2, hd]
    exact Or.inr (Nat.le_trans (by decide) hge)
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19870601
    asset := .land
    record := .landRegistry
    consent := some true
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨19870601, rfl, by decide⟩⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu3942
