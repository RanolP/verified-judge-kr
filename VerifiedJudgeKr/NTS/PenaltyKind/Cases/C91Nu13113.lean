import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1992-04-28 선고 91누13113 (부가가치세 부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_91누13113.md` (sha256 `a761fc396ce6d7bb…`).
문장 대장: `docs/nts47/ledger/91누13113.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C91Nu13113

namespace I1

/-!
## 쟁점 91누13113-1 — hold-out(사후 검증)

법원의 결론: 적법
[s22] 원문: "이 사건 처분이 적법하다고 판단한 것도 정당하고"

이 판결이 스스로 세운 법리로 증명함: amendmentKeepsDuty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "납부불성실가산세액을 합하여 납세고지" -/
  f1 : w.kind = some .unpaid
  /-- [s19] 원문: "그 납부세액을 납부하지 아니하여, 피고가 같은 해 7.19.에 이에 대하여 납부불성실가산세액을 합하여 납세고지를 하는 이 사건 처분을 하였다는 것이고, 한편 원고는 같은 해 8.25. 위의 신고를 수정하는 과세표준 및 납부세액수정신고를 하였는데 피고가 1991.2.5. 원고의 위 수정신고가 부당하다는 이유로 신고된 부가가치세 과세표준 및 세액경정을 거부하는 처분" -/
  f2 : w.payment = .shortThenAmended false

theorem holding (w : World) (hf : Findings w) : Imposable w := by
  simp [Imposable, hf.f1, UnpaidBreach, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid
    payment := .shortThenAmended false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C91Nu13113
