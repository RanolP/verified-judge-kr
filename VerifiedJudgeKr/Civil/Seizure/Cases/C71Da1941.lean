import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1971-11-09 선고 71다1941 (채권추심)

원문: precedent-kr `민사/대법원/대법원_1971-11-09_71다1941.md` (sha256 `da4fcfc7d4e1d81c…`).
문장 대장: `docs/seiz246/ledger/71다1941.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C71Da1941

namespace I1

/-!
## 쟁점 71다1941-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s8] 원문: "소외 2가 취득한 채권 전부명령은 채권압류가 경합된 상태에서 발령된 무효인 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "퇴직금 청구 채권 금 1,500,000원에 대하여 원고는 동소외인에 대한 금 1,500,000원 채권의 집행보전을 위하여 채권 가압류 신청을 하여 그 결정이 있은뒤 위 소외인에 대하여 집행력 있는 정본에 의한 채권을 가지고 있던 소외 2의 신청으로 채권압류 및 전부명령이 고지되었고 그후 원고의 위 소외 1에 대한 집행력 있는 가집행 선고부 지급명령정본에 의한 채권의 집행으로 위 가압류된 퇴직금 채권에 대한 채권압류 및 전부명령이 있게되어 원고가 받은 채권압류 및 전부명령은 소외 2의 신청에 의한 채권압류 및 전부명령과 경합되고 한편 위 소외 2가 취득한 전부명령은 원고가 이미 위와같이 가압류한 뒤에 있은 것" -/
  f1 : w.rivals = [{ kind := .provisional, whole := some true, timing := some .before }, { kind := .attachment, timing := some .after }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s8] 원문: "소외 2의 신청으로 채권압류 및 전부명령이 고지되었고" -/
  f9 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : OverlapVoid w := by
  refine ⟨hf.f9, by simp [hf.f2], Or.inl ⟨_, by rw [hf.f1]; exact List.mem_cons_self _ _, ?_, Or.inl rfl⟩⟩
  simp [Rival.live, Rival.arrived, Rival.lapsed]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .provisional, whole := some true, timing := some .before }, { kind := .attachment, timing := some .after }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C71Da1941
