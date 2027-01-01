import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1980-10-14 선고 79누447 (압류처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-10-14_79누447.md` (sha256 `1a70624ecea64a16…`).
문장 대장: `docs/nts39/ledger/79누447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C79Nu447

namespace I1

/-!
## 쟁점 79누447-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s18] 원문: "원고를 포함한 위 5인의 주주들은 모두 위 법조항 소정의 과점주주로서 제2차 납세의 무자라 할 것임에도 불구하고"

이 판결이 스스로 세운 법리로 증명함: whole_group
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s8] 원문: "1977.2.17 동 회사주주중 친족 또는 특수관계에 있는 그 판시 원판결 별지 2 표 기재 원고를 포함한 5인의 주주들이 과점주주라하여 제2차 납세의무자로 지정하고" -/
  f2 : w.noticeDate = 19770217
  /-- [s8] 원문: "위 납세의무의 성립일인 1975.12.31 현재" -/
  f3 : w.accrualDate = 19751231
  /-- [s8] 원문: "원고를 포함한 7인의 주주들이 이를 각 분할 소유하고 있는 사실" -/
  f4 : w.role = .shareholder
  /-- [s8] 원문: "동 회사의 발행주식총수는 1주당 1,000원권 20,000주인데 원고를 포함한 7인의 주주들이 이를 각 분할 소유하고 있는 사실, 위 7인의 주주들 중 창업주이며 대표이사인 소외 조성필은 4,000주를 동인의 4촌 동생인 원고는 2,000주를 동인의 처남인 윤기열은 3,600주를 동인의 동서인 이상규는 2,800주를 동인의 동서인 조필묵은 2,000주를 각 소유하고 있는 바, 위 5인의 소유 주식합계는 14,400주로서 그 소유비율은 전체의 72퍼센트에 해당된 사실" -/
  f5 : List.Sublist [{ rel := .self, bp := 1000 }, { rel := .blood 4, bp := 2000 }, { rel := .ofPivot (.blood 4) (.wifePaternalBlood 2), bp := 1800 }, { rel := .ofPivot (.blood 4) (.wifePaternalBloodSpouse 2), bp := 1400 }, { rel := .ofPivot (.blood 4) (.wifePaternalBloodSpouse 2), bp := 1000 }] w.holders

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고는 위 소외 조성필과는 4촌형제 간으로서 특수관계에 있음이 명백하나" -/
  a1 : w.specialRel { rel := .blood 4, bp := 2000 }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.extraordinary → Obligor39 w := by
  intro hx
  have hP : Pre1993 w := by simp [Pre1993, hf.f1, hf.f2]
  have hO : OldRel w := Or.inl hP
  have hpiv : ∀ r, RelOk w r → ∀ b, PivotOk w { rel := .ofPivot (.blood 4) r, bp := b } := fun r hr b =>
    ⟨_, _, rfl, hr, { rel := .blood 4, bp := 2000 }, hf.f5.subset (by simp), rfl, rfl, Or.inr ⟨by simp, ha.a1⟩⟩
  refine .pre1993 hP ⟨Or.inl hf.f4, ?_⟩ hx
  refine ⟨_, hf.f5, ⟨{ rel := .self, bp := 1000 }, by simp, rfl⟩, ?_, Or.inl ⟨by simp [Thr51, hf.f1, hf.f3], by simp [bpSum]⟩⟩
  intro h hh
  simp at hh
  rcases hh with rfl | rfl | rfl | rfl | rfl
  · exact ⟨Or.inl rfl, Or.inl trivial⟩
  · exact ⟨Or.inl rfl, Or.inr (Or.inl ⟨by simp, ha.a1⟩)⟩
  · exact ⟨Or.inl rfl, Or.inr (Or.inr (hpiv (.wifePaternalBlood 2) (Or.inl ⟨hO, by decide⟩) _))⟩
  · exact ⟨Or.inl rfl, Or.inr (Or.inr (hpiv (.wifePaternalBloodSpouse 2) (Or.inl ⟨hO, by decide⟩) _))⟩
  · exact ⟨Or.inl rfl, Or.inr (Or.inr (hpiv (.wifePaternalBloodSpouse 2) (Or.inl ⟨hO, by decide⟩) _))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := 19770217
    accrualDate := 19751231
    role := .shareholder
    holders := [{ rel := .self, bp := 1000 }, { rel := .blood 4, bp := 2000 }, { rel := .ofPivot (.blood 4) (.wifePaternalBlood 2), bp := 1800 }, { rel := .ofPivot (.blood 4) (.wifePaternalBloodSpouse 2), bp := 1400 }, { rel := .ofPivot (.blood 4) (.wifePaternalBloodSpouse 2), bp := 1000 }]
    specialRel := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C79Nu447
