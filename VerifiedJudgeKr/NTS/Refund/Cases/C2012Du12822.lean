import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2014-06-26 선고 2012두12822 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-26_2012두12822.md` (sha256 `750a37b5719bb1c9…`).
문장 대장: `docs/nts45/ledger/2012두12822.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2012Du12822

namespace I1

/-!
## 쟁점 2012두12822-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s22] 원문: "원고들로서는 이 사건 증액경정처분에 의하여 증액된 세액뿐만 아니라 이 사건 당초 처분에 의하여 부과된 세액에 대해서도 그 위법을 주장하여 취소를 구할 수 있다고 할 것이다"

**미증명** (no_facts): OriginalOpen w에는 법정신고기한 날짜가 있어야 한다(BaseDue와 Within). 판결문은 '원고들의 상속세 법정신고기한으로부터 3년의 경정청구기간이 경과하기 전인 2009. 4. 8.'이라고만 하고 법정신고기한 날짜, 상속개시일, 과세기간을 적지 않았다. 이 구절은 증액경정일이 기간 안이라는 결론 자체여서 판단 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2009. 4. 8. 이 사건 증액경정처분이 있었던 사실" -/
  f1 : w.increaseDate = some 20090408
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.addlDue = none
  /-- [s22] 원문: "최초 신고 및 수정신고한 과세표준 및 세액을 그대로 부과한 처분인 사실" -/
  f3 : w.determined = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    increaseDate := some 20090408
    determined := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2012Du12822
