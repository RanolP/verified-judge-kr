import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-09-13 선고 2013다23464 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-09-13_2013다23464.md` (sha256 `a63fae3b81a6cc43…`).
문장 대장: `docs/tort766/ledger/2013다23464.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da23464

namespace I3

/-!
## 쟁점 2013다23464-3 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s29] 원문: "이 부분 손해배상청구의 소에 관한 피고의 소멸시효 항변을 배척한 원심의 판단은 결론적으로 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 진실규명결정일인 2007. 7. 3." -/
  f1 : w.truthFindingDate = some 20070703
  /-- [s10] 원문: "피고 소속 국군 ○○사단 20연대 2대대 5중대" -/
  f2 : w.debtor = .state
  /-- [s28] 원문: "원고들이 진실규명결정일로부터 3년이 경과하기 전에 피고를 상대로 이 부분 손해배상청구의 소를 제기한 것이어서" -/
  f3 : ∃ c, w.claimDate = some c ∧ c ≤ addYears 20070703 3

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고들은 피고의 소멸시효 항변을 배제할 만한 상당한 기간 내에 권리행사를 한 것으로 봄이 상당하다" -/
  a1 : ∃ c, w.claimDate = some c ∧ Timely w 20070703 c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨c, hc, ht⟩ := ha.a1
  exact Or.inr (Or.inr ⟨20070703, c, relief_of_truth_finding w _ hf.f2 hf.f1, hc, ht⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20070703
    claimDate := some 20100628
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨20100628, rfl, by decide⟩⟩, ⟨⟨20100628, rfl, .special (by simp [model, World.base]) (by decide)⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2013다23464-4 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s32] 원문: "위 각 손해배상청구에 대하여는 피고의 소멸시효 항변이 권리남용에 해당한다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 진실규명결정일인 2007. 7. 3." -/
  f1 : w.truthFindingDate = some 20070703
  /-- [s10] 원문: "피고 소속 국군 ○○사단 20연대 2대대 5중대" -/
  f2 : w.debtor = .state
  /-- [s32] 원문: "2012. 6. 29. 원심에 제출한 항소이유서에서야 비로소 원고 1은 할머니 소외 2 외에도 사촌형 소외 1의 사망으로 인한 손해배상을 청구하고, 원고 2는 어머니 소외 14, 형 소외 1 외에도 할머니 소외 2의 사망으로 인한 손해배상을 청구하였음이 명백하고" -/
  f3 : w.claimDate = some 20120629

theorem holding (w : World) (hf : Findings w) : LateAfterRelief w := by
  exact ⟨20070703, 20120629, relief_of_truth_finding w _ hf.f2 hf.f1, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20070703
    claimDate := some 20120629 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2013다23464-5 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s34] 원문: "원고 4의 여동생인 아기의 사망으로 인한 손해배상청구에 관하여 원고 4가 이 사건 진실규명결정일로부터 상당한 기간 내에 권리행사를 하였다고 볼 수 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 진실규명결정일인 2007. 7. 3." -/
  f1 : w.truthFindingDate = some 20070703
  /-- [s10] 원문: "피고 소속 국군 ○○사단 20연대 2대대 5중대" -/
  f2 : w.debtor = .state
  /-- [s33] 원문: "2011. 10. 14.에 이르러 제1심에 제출한 준비서면 및 2011. 12. 1.자 청구취지 확장신청서를 통해서야 비로소 원고 4는 여동생인 아기의 사망으로 인한 손해배상청구를 추가하고" -/
  f3 : w.claimDate = some 20111014 ∨ w.claimDate = some 20111201

theorem holding (w : World) (hf : Findings w) : LateAfterRelief w := by
  have hr := relief_of_truth_finding w _ hf.f2 hf.f1
  rcases hf.f3 with h | h
  · exact ⟨20070703, 20111014, hr, h, by decide⟩
  · exact ⟨20070703, 20111201, hr, h, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20070703
    claimDate := some 20111014 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, Or.inl rfl⟩

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2013다23464-6 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s34] 원문: "원심으로서는 원고 5가 소장에서 누나 소외 3, 4 중 누구의 사망으로 인한 손해배상청구를 하였던 것인지를 가려보았어야 할 것이다"

**미증명** (court_undetermined): 대법원은 원고 5의 소외 3, 4 사망으로 인한 청구 가운데 적어도 1명에 관하여는 상당한 기간 내의 권리행사가 아니라고 하면서도, 소장(2010. 6. 28.)에서 누구의 사망으로 인한 청구를 했는지 특정할 수 없다며 원심이 가려보았어야 한다고 하여 파기환송했다. 이 청구 전체의 권리행사일과 시효 항변의 당부에 관한 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 진실규명결정일인 2007. 7. 3." -/
  f1 : w.truthFindingDate = some 20070703
  /-- [s10] 원문: "피고 소속 국군 ○○사단 20연대 2대대 5중대" -/
  f2 : w.debtor = .state

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReliefOn w 20070703 := by
  exact relief_of_truth_finding w _ hf.f2 hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20070703 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I6

end VJK.Civil.TortLimitation.Cases.C2013Da23464
