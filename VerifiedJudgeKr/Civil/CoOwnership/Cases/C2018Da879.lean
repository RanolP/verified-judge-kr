import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2020-05-21 선고 2018다879 (공유물분할[금전채권자가 채무자를 대위해서 부동산에 관한 공유물분할청구권을 행사할 수 있는지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2020-05-21_2018다879.md` (sha256 `63b75232ffc12350…`).
문장 대장: `docs/coown265/ledger/2018다879.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2018Da879

namespace I1

/-!
## 쟁점 2018다879-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s97] 원문: "공유물분할청구권을 대위행사할 수 있다고 본 원심의 판단에는 금전채권자의 공유물분할청구권 대위행사에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (rule_gap): 순환: 다툰 점이 바로 대위행사에 보전의 필요성이 있는지다. PartitionBarred로 증명하려면 필요성을 인정할 특별한 사정이 없다는 판단(¬ w.subrogationNeed)을 받아야 하는데, 이는 법원의 결론(s39, s42, s97) 자체다. 공동근저당 때문에 지분 경매로는 남을 가망이 없다는 사정만으로는 예외가 되지 않는다는 법리(s42)는 원자 사실로 규칙에 들어 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고가 소외 1에 대한 금전채권을 보전하기 위하여 소외 1을 대위하여 피고를 상대로 이 사건 아파트에 관한 공유물분할을 청구할 수 있다고 판단하였다" -/
  f1 : w.byMoneyCreditor = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    byMoneyCreditor := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2018Da879
