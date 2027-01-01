import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1980-09-30 선고 78다1292 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_1980-09-30_78다1292.md` (sha256 `cf159f4965851b54…`).
문장 대장: `docs/seiz246/ledger/78다1292.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C78Da1292

namespace I1

/-!
## 쟁점 78다1292-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s19] 원문: "위 별단예금 반환채권에 대한 피고의 전부명령은 무효라고 할 것"

이 판결이 스스로 세운 법리로 증명함: overlap_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "소외 정성순은 동인의 위 전준근에 대한 금 1,000만원의 집행력 있는 공정증서 정본에 의한 채권으로서 1976.9.25 채무자인위 전준근의 제3채무자인 위 소외 은행에 대한 위 별단예금 반환채권을 압류하였는데 그 후 피고는 1976.9.28 위 전준근을 상대로 한 위 약속어음금 지급의 확정판결을 받고 동 확정판결에 기하여 1976.10.23 위 전준근의 위 소외은행에 대한 위 별단예금 반환채권을 압류함과 동시에 전부명령을 받은 후, 위 소외 은행에 대하여 위 전부금의 지급을 구하자, 동 소외 은행의 당좌계대리였던 원고는 먼저 송달받은 위 정성순의 채권압류 명령" -/
  f1 : w.rivals = [{ kind := .attachment, whole := some true, timing := some .before }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s18] 원문: "위 별단예금 반환채권을 압류함과 동시에 전부명령을 받은" -/
  f9 : w.order = some .transfer
  /-- [s18] 원문: "1976.10.23 위 전준근의 위 소외은행에 대한 위 별단예금 반환채권을 압류함과 동시에 전부명령을 받은" -/
  f3 : w.seizedWhole = some true

theorem holding (w : World) (hf : Findings w) : OverlapVoid w := by
  have _ := hf.f3
  refine ⟨hf.f9, by simp [hf.f2], Or.inl ⟨_, by rw [hf.f1]; exact List.mem_cons_self _ _, ?_, Or.inl rfl⟩⟩
  simp [Rival.live, Rival.arrived, Rival.lapsed]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .attachment, whole := some true, timing := some .before }]
    seizedWhole := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C78Da1292
