import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 서울지법 북부지원 2003-06-05 선고 2002고단5473 (병역법위반)

원문: precedent-kr `형사/하급심/서울지법 북부지원_2003-06-05_2002고단5473.md` (sha256 `387492991fdac6a6…`).
문장 대장: `docs/mil88/ledger/2002고단5473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2002GoDan5473

namespace I1

/-!
## 쟁점 2002고단5473-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s46] 원문: "피고인의 입영기피에 대하여는 병역법 제88조 제1항 정당한 사유가 있다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "35사단에 입영하라는 현역병 입영통지서" -/
  f1 : w.service = some .active
  /-- [s10] 원문: "피고인은 2002. 9. 6. 서울지방병무청장으로부터" -/
  f2 : w.noticeOn = some 20020906
  /-- [s10] 원문: "같은 달 23. 13:00경까지 전주시 덕진구 송천동 소재 35사단에 입영하라는" -/
  f3 : w.enlistOn = some 20020923
  /-- [s43] 원문: "2002. 9. 26. 병무청을 방문하여 입영의사를 밝혔는데" -/
  f4 : w.offeredOn = some 20020926
  /-- [s43] 원문: "지연입영이 불가능하다는 말을 듣고 입영을 포기하였다고 보인다" -/
  f5 : w.blocked = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  refine not_evasion_of_cause w ?_
  refine Or.inr (Or.inl ⟨hf.f5, Or.inr ⟨20020926, 20020923, dayNum 20020928, hf.f4, hf.f3, ?_, by decide, by decide⟩⟩)
  simp [lastDay, graceDays, hf.f1, hf.f2, hf.f3, dayNum, weekday]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .active
    noticeOn := some 20020906
    enlistOn := some 20020923
    offeredOn := some 20020926
    blocked := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2002GoDan5473
