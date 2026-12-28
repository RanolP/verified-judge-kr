import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1995-04-07 선고 94다59868 (추심금)

원문: precedent-kr `민사/대법원/대법원_1995-04-07_94다59868.md` (sha256 `f6f6fd7c8f46ff10…`).
문장 대장: `docs/seiz246/ledger/94다59868.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C94Da59868

namespace I1

/-!
## 쟁점 94다59868-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s9] 원문: "위 전평규의 전부명령 또한 원고의 가압류와 경합된 상태에서 발하여진 것으로서 무효"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "판시 건물임차보증금 35,200,000원(제1심판결의 금 32,500,000원은 오기로 보인다)의 반환채권에 관하여 원고가 1992.1.28. 이를 가압류하였고, 이어 소외인이 1992.10.14. 이를 다시 가압류한 후 1992.12.9. 그 압류 및 전부명령을 받았으며" -/
  f1 : w.rivals = [{ kind := .provisional, whole := some true, timing := some .before }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s8] 원문: "1992.12.9. 그 압류 및 전부명령을 받았으며" -/
  f9 : w.order = some .transfer
  /-- [s9] 원문: "피고는 위 전평규의 전부명령을 송달받기 이전에 이미 원고의 가압류결정을 송달받았을" -/
  f3 : ∀ r, r ∈ w.rivals → r.timing = some .before

theorem holding (w : World) (hf : Findings w) : OverlapVoid w := by
  have _ := hf.f3
  refine ⟨hf.f9, by simp [hf.f2], Or.inl ⟨_, by rw [hf.f1]; exact List.mem_cons_self _ _, ?_, Or.inl rfl⟩⟩
  simp [Rival.live, Rival.arrived, Rival.lapsed]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .provisional, whole := some true, timing := some .before }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C94Da59868
