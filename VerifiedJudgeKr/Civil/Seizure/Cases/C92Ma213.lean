import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1992-04-15 선고 92마213 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1992-04-15_92마213.md` (sha256 `6a24e948d7f8e4ef…`).
문장 대장: `docs/seiz246/ledger/92마213.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C92Ma213

namespace I1

/-!
## 쟁점 92마213-1 — 보정용

법원의 결론: 적법한 항고사유가 아니다
[s8] 원문: "이것을 이유로 하여서는 스스로 불복의 사유로 삼을 수 없다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: absent_ground
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "이 사건 압류 및 전부명령의 대상이 된 공탁금출급청구채권의 채권자는 신청외 유한회사 효성콘크리트이고 재항고인은 그 대표이사에 불과함에도 불구하고 위 채권에 대하여 채무자를 재항고인, 제3채무자를 대한민국으로 하여 압류 및 전부명령을 한 것은 위법하다는 재항고인의 주장" -/
  f1 : w.ground = some .claimAbsentByDebtor
  /-- [s6] 원문: "이 사건 채권압류 및 전부명령" -/
  f2 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inr (Or.inl hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .claimAbsentByDebtor
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C92Ma213
