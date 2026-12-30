import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1989-08-08 선고 88다카24868 (소유권이전등기말소)

원문: precedent-kr `민사/대법원/대법원_1989-08-08_88다카24868.md` (sha256 `a5c38c92c8ca1cf0…`).
문장 대장: `docs/coown265/ledger/88다카24868.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C88DaKa24868

namespace I1

/-!
## 쟁점 88다카24868-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s9] 원문: "위 소외 회사의 지분위에 설정된 피고은행의 근저당권은 공유물분할 후에도 이 사건 토지와 위 각 공장용지 위에 위 지분의 비율대로 존속하는 것인 바"

**미증명** (other): 순환: 이 사건 토지에 대한 근저당권의 피담보채권을 소멸시키는 합의가 있었는지가 다툰 바로 그 점이다. MortgageRemains에 필요한 w.mortgagePact = some false를 받으려면 그런 합의를 인정할 자료가 없고 목적물 변경 합의에 그것이 들어 있지 않다는 판단(s8, s9)을 받아야 한다. 또 협의분할은 SoleOwnership에 분할 등기가 필요한데, 등기를 마쳤다고 인정된 것은 공장용지뿐이고 원고 몫인 이 사건 토지의 소외회사 지분은 여전히 소외회사 명의라고 적혀 있다(s7).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "위 소외회사 소유의 816분의 640지분에 대하여 1978.2.10, 1979.1.20, 그해 4.27, 1980.2.18, 그해 12.19. 모두 5회에 걸쳐 채무자를 위 소외회사로 한 각 근저당권설정등기를 경료한 사실" -/
  f1 : w.shareMortgage = some true
  /-- [s7] 원문: "단독소유로 하는 공유물분할의 합의를 하고" -/
  f2 : w.partitionBy = some .agreement

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    shareMortgage := some true
    partitionBy := some .agreement }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C88DaKa24868
