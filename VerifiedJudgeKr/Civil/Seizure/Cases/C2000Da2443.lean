import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2000-05-30 선고 2000다2443 (전부금)

원문: precedent-kr `민사/대법원/대법원_2000-05-30_2000다2443.md` (sha256 `4fdca565c7ea83ac…`).
문장 대장: `docs/seiz246/ledger/2000다2443.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Da2443

namespace I1

/-!
## 쟁점 2000다2443-1 — 검증용(사후 검증)

법원의 결론: 제3채무자는 압류 전의 항변사유로 전부채권자에게 대항할 수 있다
[s9] 원문: "피고는 위 약정에 따른 지급으로 원고에게 대항할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 채권압류 및 전부명령이 피고에게 송달된 1998. 4. 11." -/
  f1 : w.servedOn = some 19980411
  /-- [s9] 원문: "원고의 채권압류 및 전부명령" -/
  f2 : w.order = some .transfer
  /-- [s9] 원문: "보다 전인 1998. 3. 28.에 이루어졌으므로" -/
  f3 : w.directPayAgreed = some 19980328
  /-- [s9] 원문: "피고가 대영방수의 근로자들에게 1998. 4. 11.과 1998. 4. 13. 지급한 임금상당액" -/
  f4 : w.directPaid = some true

theorem holding (w : World) (hf : Findings w) : WageDefenceAvails w := by
  exact ⟨hf.f2, hf.f4, _, _, hf.f3, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    servedOn := some 19980411
    order := some .transfer
    directPayAgreed := some 19980328
    directPaid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2000Da2443
