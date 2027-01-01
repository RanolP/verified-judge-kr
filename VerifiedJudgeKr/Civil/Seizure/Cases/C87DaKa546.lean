import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1988-08-23 선고 87다카546 (전부금)

원문: precedent-kr `민사/대법원/대법원_1988-08-23_87다카546.md` (sha256 `b1e19fabf1560c43…`).
문장 대장: `docs/seiz246/ledger/87다카546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C87DaKa546

namespace I1

/-!
## 쟁점 87다카546-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s19] 원문: "위 소외회사의 전부명령은 원고의 압류와 경합된 상태에서 이루어진 것이므로 무효"

이 판결이 스스로 세운 법리로 증명함: overlap_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고는 1985.7.19. 소외 김의관을 채무자로 피고를 제3채무자로 하여 소외 김의관의 피고에 대한 금 5,836,550원의 유류대금채권에 대하여 채권압류 및 전부명령을 얻었고 한편 소외 한국연료주식회사는 같은 채권 중 금 5,100,000원에 대하여 그 전인 같은 해 6.27.채권가압류결정을 얻었으며 같은 해 8.13.에는 채권본 압류 및 전부명령을 얻어 각 그 무렵 피고에게 위 명령정본이 송달되었다" -/
  f1 : w.rivals = [{ kind := .attachment, whole := some true, timing := some .before }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s18] 원문: "같은 해 8.13.에는 채권본 압류 및 전부명령을 얻어" -/
  f9 : w.order = some .transfer
  /-- [s19] 원문: "위 소외회사의 전부명령을 송달받기 이전에 이미 원고의 압류 및 전부명령을 송달받은 것" -/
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
    rivals := [{ kind := .attachment, whole := some true, timing := some .before }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C87DaKa546
