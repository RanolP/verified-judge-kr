import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-08-11 선고 2008마1048 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2008-08-11_2008마1048.md` (sha256 `ed95151a01a8d74f…`).
문장 대장: `docs/seiz246/ledger/2008마1048.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2008Ma1048

namespace I1

/-!
## 쟁점 2008마1048-1 — 검증용(사후 검증)

법원의 결론: 항고법원은 항고에 관한 재판을 정지해야 한다
[s14] 원문: "이러한 경우 원심으로서는 항고에 관한 재판을 정지한 다음 잠정적인 집행정지가 종국적인 집행취소나 집행속행으로 결말이 나는 것을 기다려 결정을 하여야 하는 것인바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이를 기다리지 아니하고 항고를 기각한 원심결정" -/
  f1 : w.final = some false
  /-- [s13] 원문: "원심에서 위 집행권원에 기한 강제집행을 정지한다는 결정 정본이 제출되었음" -/
  f2 : w.ground = some .stayDocument
  /-- [s13] 원문: "이 사건 채권압류 및 전부명령을 발하였는데" -/
  f3 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : MustSuspend w := by
  exact ⟨hf.f3, hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    final := some false
    ground := some .stayDocument
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2008Ma1048
