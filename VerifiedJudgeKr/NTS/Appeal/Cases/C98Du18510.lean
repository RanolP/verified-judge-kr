import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2000-09-22 선고 98두18510 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-22_98두18510.md` (sha256 `d36c079b54dc020b…`).
문장 대장: `docs/nts55/ledger/98두18510.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C98Du18510

namespace I1

/-!
## 쟁점 98두18510-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s9] 원문: "그 기산일로부터 60일이 경과한 1997. 7. 22.에 제기된 이 사건 소는 부적법하다고 할 수밖에 없다"

이 판결이 스스로 세운 법리로 증명함: raised_own_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1992 과세연도 종합소득세부과처분을 하고" -/
  f1 : w.tax = .national
  /-- [s9] 원문: "제2차로 같은 해 10월 1일에 각각 증액경정처분을 한 데에 대하여" -/
  f2 : w.dispDate = some 19951001
  /-- [s9] 원문: "제2차 증액경정처분에 대한 심판결정이 제1차 증액경정처분에 대한 심판결정 이전에 있었고" -/
  f3 : (w.claim .tribunal).made = true
  /-- [s9] 원문: "그 처분에 대한 심판결정 통지 수령일인 1996. 11. 26." -/
  f4 : (w.claim .tribunal).notice = some 19961126
  /-- [s9] 원문: "그 내용이 원고들의 청구를 인용하는 결정이었다 하여" -/
  f5 : (w.claim .tribunal).reinvest = false
  /-- [s9] 원문: "1997. 7. 22.에 제기된 이 사건 소" -/
  f6 : w.suitFiled = some 19970722
  /-- [s10] 원문: "제소를 위한 불변기간인 60일이 지난 뒤에야 비로소 취소대상처분을 제2차 증액경정처분으로 변경한 점" -/
  f7 : ∃ a, w.suitAmended = some a

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고들이 책임질 수 없는 사유로 인하여 불변기간인 제소기간을 준수할 수 없었던 경우에 해당한다고 볼 수도 없다" -/
  a1 : ¬ w.blamelessDelay

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w ∧ ¬ w.blamelessDelay := by
  refine ⟨unlawful_of_suitLate w (suitLate_decision w .tribunal 19961126 19970722 (Or.inl hf.f1)
    (.filed _ hf.f6) (Or.inl ⟨rfl, hf.f3⟩) hf.f5 (noticed_self w hf.f4) ?_), ha.a1⟩
  apply not_suitWithin_of_gap
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19951001
    claim := fun s => match s with
      | .tribunal => { made := true, notice := some 19961126 }
      | _ => {}
    suitFiled := some 19970722
    suitAmended := some 19970901 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨_, rfl⟩⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C98Du18510
