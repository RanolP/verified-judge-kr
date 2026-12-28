import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1994-11-22 선고 94다25728 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_1994-11-22_94다25728.md` (sha256 `3fc929da3be800de…`).
문장 대장: `docs/mort360/ledger/94다25728.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C94Da25728

namespace I1

/-!
## 쟁점 94다25728-1 — hold-out(사후 검증)

법원의 결론: 물상대위로 우선변제를 받지 못한다
[s10] 원문: "위 배당절차에서 우선변제를 받을 수 없다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: subro_deadline
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "배당요구의 종기가 지난 같은 해 12.2에야 비로소 물상대위에 기한 채권압류 및 전부명령을 받고" -/
  f1 : w.orderedOn = some 19921202
  /-- [s10] 원문: "배당요구의 종기, 즉 대한민국이 사유신고를 한 1992.11.17." -/
  f2 : w.demandDeadline = some 19921117
  /-- [s10] 원문: "물상대위에 기한 채권압류 및 전부명령을 받고" -/
  f3 : w.exercise = some .attachment

theorem holding (w : World) (hf : Findings w) : SubrogationLost w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f3, 19921202, 19921117, hf.f1, hf.f2, by decide⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    orderedOn := some 19921202
    demandDeadline := some 19921117
    exercise := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다25728-2 — hold-out(사후 검증)

법원의 결론: 배당받은 다른 채권자에게 부당이득을 구할 수 없다
[s10] 원문: "부당이득이 된다는 원고의 청구를 이유 없다고 배척한 원심의 조치는 정당하다"

이 판결이 스스로 세운 법리로 증명함: no_restitution, subro_deadline
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "배당요구의 종기가 지난 같은 해 12.2에야 비로소 물상대위에 기한 채권압류 및 전부명령을 받고" -/
  f1 : w.orderedOn = some 19921202
  /-- [s10] 원문: "배당요구의 종기, 즉 대한민국이 사유신고를 한 1992.11.17." -/
  f2 : w.demandDeadline = some 19921117
  /-- [s9] 원문: "피고의 위 가압류의 피보전채권액인 금 2,145,000,000원의 비율에 따라 원고에게 금 289,000원을, 피고에게 금 24,766,100원을 각 배당하여 피고는 그 배당금을 수령하였음" -/
  f3 : w.recipient = some .otherCreditor
  /-- [s10] 원문: "물상대위에 기한 채권압류 및 전부명령을 받고" -/
  f4 : w.exercise = some .attachment

theorem holding (w : World) (hf : Findings w) : NoRestitution w := by
  refine ⟨?_, hf.f3⟩
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f4, 19921202, 19921117, hf.f1, hf.f2, by decide⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    orderedOn := some 19921202
    demandDeadline := some 19921117
    recipient := some .otherCreditor
    exercise := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C94Da25728
