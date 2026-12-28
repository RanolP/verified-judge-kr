import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1983-08-23 선고 83다카450 (전부금)

원문: precedent-kr `민사/대법원/대법원_1983-08-23_83다카450.md` (sha256 `c67031144cd29dc4…`).
문장 대장: `docs/seiz246/ledger/83다카450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C83DaKa450

namespace I1

/-!
## 쟁점 83다카450-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s13] 원문: "압류가 경합된 상태에서 발부된 원고의 본건 전부명령은 효력이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이어 1981.9.29 채권전부명령을 득하였고 한편 소외 김용백은 위 회사에 대하여 금 5,180,000원의 약속어음금채권의 집행으로 1979.12.12 위 소외 회사의 피고에 대한 위 공사금채권에 대한 압류 및 전부명령을 받아" -/
  f1 : w.rivals = [{ kind := .attachment, whole := true, timing := some .before }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s12] 원문: "기록상 이런 절차를 밟았다고 볼 자료가 없는" -/
  f3 : ∀ r, r ∈ w.rivals → r.lapse = none

theorem holding (w : World) (hf : Findings w) : OverlapVoid w := by
  have _ := hf.f3
  refine ⟨by simp [hf.f2], Or.inl ⟨_, by rw [hf.f1]; exact List.mem_cons_self _ _, ?_, Or.inl rfl⟩⟩
  simp [Rival.live, Rival.arrived, Rival.lapsed]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rivals := [{ kind := .attachment, whole := true, timing := some .before }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C83DaKa450
