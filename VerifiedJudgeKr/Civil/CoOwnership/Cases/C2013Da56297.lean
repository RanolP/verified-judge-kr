import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2015-12-10 선고 2013다56297 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2015-12-10_2013다56297.md` (sha256 `cbea6e0b41828f7f…`).
문장 대장: `docs/coown265/ledger/2013다56297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2013Da56297

namespace I1

/-!
## 쟁점 2013다56297-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s14] 원문: "원심이 원고가 소외인을 대위하여 이 사건 부동산에 관하여 공유물분할을 청구할 수 있다고 판단한 다음"

**미증명** (rule_gap): 2020. 5. 21. 전에 금전채권자의 대위 분할청구를 허용한 결론을 말하는 목표가 규칙에 없다. PartitionSuit는 금전채권자의 대위청구가 아닐 것을 요구하고, SubrogationBarred는 2020. 5. 21.부터 막히는 경우만 말한다. PartitionElements는 대위할 수 있는지를 말하지 않으므로 맞추어 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "소외인에 대한 금전채권을 보전하기 위해서 소외인을 대위하여 소외인의 피고에 대한 공유물분할청구권을 행사할" -/
  f1 : w.byMoneyCreditor = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    byMoneyCreditor := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다56297-2 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s14] 원문: "이 사건 부동산을 경매에 부쳐 그 대금을 분할할 것을 명한 것에 상고이유의 주장과 같이 공유물분할청구권을 대위행사하는 경우의 공유물분할방법에 관한 법리를 오해한 위법이 없다"

**미증명** (other): 순환: 경매분할이 옳은지가 상고이유로 다툰 점이어서, 현물분할이 곤란하거나 가액이 현저히 줄 염려가 있다는 판단(s13)을 받으면 결론을 받는 것과 같다. 상가건물의 1개 호실이라는 등의 사실에서 이를 끌어내는 규칙은 없다. MethodLawful에 필요한, 가격배상으로 풀 수 없다는 말도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 부동산을 경매에 부쳐 그 대금을 분할할 것을 명한 것" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2013Da56297
