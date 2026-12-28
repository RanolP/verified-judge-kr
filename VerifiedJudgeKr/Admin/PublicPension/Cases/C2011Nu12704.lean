import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울고등법원 2011-10-26 선고 2011누12704 (퇴직급여제한지급처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2011-10-26_2011누12704.md` (sha256 `c3f9a12c962ac8c4…`).
문장 대장: `docs/opens65/ledger/2011누12704.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2011Nu12704

namespace I1

/-!
## 쟁점 2011누12704-1 — 검증용(사후 검증)

법원의 결론: 급여 감액사유에 해당하지 않는다
[s17] 원문: "이 조항에서 말하는 ‘금품 수수로 징계 해임된 때’에 해당한다고 볼 수는 없다"

**미증명** (other): 순환: 직무와 관련 없는 금품 수수가 제3호에 들지 않는다는 해석(¬ w.privateMoneyCovered)과 이 사건 금원이 직무와 관련이 없다는 분류가 모두 다툰 점이고, 이를 법원의 평가로 받아야만 결론이 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 조항에서 말하는 ‘금품 수수로 징계 해임된 때’에 해당한다고 볼 수는 없다" -/
  f1 : w.reason = some .removal
  /-- [s17] 원문: "원고가 징계 해임된 이유는" -/
  f2 : ∃ d, w.removedOn = some d
  /-- [s17] 원문: "기망하여 소외 1로부터 금원을 수수하였다" -/
  f3 : ∃ l, w.misconducts = some [.received l]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .removal
    removedOn := some 20100101
    misconducts := some [.received .private_] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2011Nu12704
