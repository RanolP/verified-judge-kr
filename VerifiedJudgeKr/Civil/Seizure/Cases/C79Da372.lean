import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1979-05-15 선고 79다372 (추심채무금)

원문: precedent-kr `민사/대법원/대법원_1979-05-15_79다372.md` (sha256 `1376ec6040e6781c…`).
문장 대장: `docs/seiz246/ledger/79다372.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C79Da372

namespace I1

/-!
## 쟁점 79다372-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s10] 원문: "그뒤 압류가 경합된 상태에서 또다시 발하여진 소외 이석일의 전부명령은 어느 것이나 그 효력을 나타낼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이어 1977. 6. 28 채권압류 및 전부명령을 얻은 사실 및 다른 한편으로는 소외 이윤호 역시 소외 장기환의 피고에 대한 위 채권에 대하여 채권압류 및 전부명령을 신청한 바 있고 위 법원은 그 신청에 의하여 1977. 6. 27 위 채권을 압류함과 아울러 압류된 채권은 지급에 갈음하여 위 소외 이윤호에게 전부한다는 내용의 채권압류 및 전부명령을 발하였으며, 위 명령은 그날로 제3채무자인 피고에게 송달된 사실" -/
  f1 : w.rivals = [{ kind := .attachment, whole := some true, timing := some .before, date := some 19770627 }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s9] 원문: "1977. 6. 28 채권압류 및 전부명령을 얻은 사실" -/
  f9 : w.order = some .transfer
  /-- [s9] 원문: "이어 1977. 6. 28 채권압류 및 전부명령을 얻은 사실" -/
  f3 : w.ordered = some 19770628

theorem holding (w : World) (hf : Findings w) : OverlapVoid w := by
  have _ := hf.f3
  refine ⟨hf.f9, by simp [hf.f2], Or.inl ⟨_, by rw [hf.f1]; exact List.mem_cons_self _ _, ?_, Or.inl rfl⟩⟩
  simp [Rival.live, Rival.arrived, Rival.lapsed]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .attachment, whole := some true, timing := some .before, date := some 19770627 }]
    ordered := some 19770628 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C79Da372
