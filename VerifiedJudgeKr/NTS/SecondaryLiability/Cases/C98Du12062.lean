import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1998-12-08 선고 98두12062 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-08_98두12062.md` (sha256 `b6983ca4eb874e2f…`).
문장 대장: `docs/nts39/ledger/98두12062.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C98Du12062

namespace I1

/-!
## 쟁점 98두12062-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "이 부분 원심판결에는 과점주주의 제2차 납세의무에 관한 법리를 오해하거나 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 원심이 인정한 사실(대표이사의 아들들, 이사 등재, 횡령한 재산을 함께 생활비로 사용)'만으로는' 경영을 사실상 지배하였다고 보기 어렵다고 하고(s12), 법리오해 또는 심리미진을 이유로 이 부분을 파기환송했다(s13, s19). 위 원고들이 경영을 사실상 지배하지 않았다(¬ w.controlsMgmt)거나 제2차 납세의무가 없다고 스스로 확정한 구절은 없다. 또 대법원이 든 전제인 '(다)목과 (라)목은 헌법재판소 위헌결정(97헌가13)으로 효력을 상실'(s11)은 규칙에 없어서, 규칙으로는 이사 등재(f4)와 과점주주 요건에서 라목(officer1994)으로 출자자 해당이 나올 수 있다(이 점은 rule_gap이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "1996. 2. 9. 소외 2 및 원고들을 제2차 납세의무자로 지정, 그 납부고지를 한 사실" -/
  f2 : w.noticeDate = 19960209
  /-- [s9] 원문: "소외 1 회사의 주주명부에 총발행주식 34,973주 중" -/
  f3 : w.role = .shareholder
  /-- [s12] 원문: "법인등기부에 이사로 등재되어 있으며" -/
  f4 : w.officerPost = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Y1994 w ∧ EligibleRole w := by
  exact ⟨by simp [Y1994, hf.f1, hf.f2], Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := 19960209
    role := .shareholder
    officerPost := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두12062-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s16] 원문: "위 원고를 소외 1 회사에 대한 제2차 납세의무자로 본 원심의 결론은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "1996. 2. 9. 소외 2 및 원고들을 제2차 납세의무자로 지정, 그 납부고지를 한 사실" -/
  f2 : w.noticeDate = 19960209
  /-- [s16] 원문: "소외 1 회사의 주식 전부를 소유한" -/
  f3 : w.role = .shareholder
  /-- [s9] 원문: "원고 1은 소외 2의 남편이고 원고 1과 소외 2는 그 아들들인데, 소외 1 회사의 주주명부에 총발행주식 34,973주 중 소외 2는 17,487주(50%), 원고 1은 10,000주(28.6%)" -/
  f4 : [({ rel := .spouse, bp := 5000, status := .registered } : Holder), { rel := .self, bp := 2860, status := .registered }].Sublist w.holders
  /-- [s16] 원문: "소외 1 회사의 감사로 등재되어 있으며" -/
  f5 : w.officerPost = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "그의 처인 소외 2 등과 함께 소외 1 회사의 주식 전부를 소유한" -/
  a1 : ¬ w.nominal { rel := .spouse, bp := 5000, status := .registered }
  /-- [s16] 원문: "그의 처인 소외 2 등과 함께 소외 1 회사의 주식 전부를 소유한" -/
  a2 : ¬ w.nominal { rel := .self, bp := 2860, status := .registered }
  /-- [s16] 원문: "위 원고는 소외 2와 함께 소외 1 회사의 경영을 사실상 지배하는 지위에 있었다고 보여지므로" -/
  a3 : w.controlsMgmt

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  have hy : Y1994 w := by simp [Y1994, hf.f1, hf.f2]
  refine .control1994 hy ⟨Or.inl hf.f3, ?_⟩ ha.a3
  refine ⟨[{ rel := .spouse, bp := 5000, status := .registered }, { rel := .self, bp := 2860, status := .registered }], hf.f4, ⟨{ rel := .self, bp := 2860, status := .registered }, by simp, rfl⟩, ?_, ?_⟩
  · intro h hh
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hh
    rcases hh with rfl | rfl
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1⟩), Or.inl trivial⟩
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a2⟩), Or.inl trivial⟩
  · by_cases hd : w.accrualDate < 20070101
    · exact Or.inl ⟨by simp [Thr51, hf.f1, hd], by decide⟩
    · exact Or.inr ⟨by simpa [Thr50, hf.f1] using Nat.le_of_not_lt hd, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := 19960209
    role := .shareholder
    holders := [{ rel := .spouse, bp := 5000, status := .registered }, { rel := .self, bp := 2860, status := .registered }]
    officerPost := true
    controlsMgmt := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C98Du12062
