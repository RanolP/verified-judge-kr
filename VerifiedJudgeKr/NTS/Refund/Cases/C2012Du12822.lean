import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2014-06-26 선고 2012두12822 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-26_2012두12822.md` (sha256 `750a37b5719bb1c9…`).
원심: 서울고등법원 2012-05-04 선고 2011누37291, precedent-kr `세무/하급심/서울고등법원_2012-05-04_2011누37291.md` (sha256 `74bd2d08e64d4204…`).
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

**미증명** (rule_gap): 원심에서 상속세 법정신고기한 2007. 10. 30.을 가져왔고 증액경정일 2009. 4. 8.은 그 1년 뒤다. 이 기간이 3년(제6303호 이후 체계)임을 쓰려면 From2000 w가 필요한데, 규칙은 과세기간 종료일이나 'YYYY년 귀속' 연도로만 가른다. 상속세에는 과세기간이 없고(rules_notes 2번의 모호점) 판결문도 그런 연도를 적지 않는다. 상속개시일을 과세기간 종료일로 넣지 않았다. s22의 '3년의 경정청구기간이 경과하기 전'은 결론 자체라 전제로 쓰지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2009. 4. 8. 이 사건 증액경정처분이 있었던 사실" -/
  f1 : w.increaseDate = some 20090408
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.addlDue = none
  /-- [s22] 원문: "최초 신고 및 수정신고한 과세표준 및 세액을 그대로 부과한 처분인 사실" -/
  f3 : w.determined = true
  /-- [원심 서울고등법원 2012-05-04 선고 2011누37291 · a55] 원문: "상속세 과세표준 신고기한인 2007. 10. 30."
  상급심에서 파기·배척되지 않음: 원심 파기 사유는 당초 처분분의 불가쟁력 판단(s21-s23)이고 신고기한은 다투어지지 않음. 대법원도 법정신고기한을 전제로 판단함(s22) -/
  f4 : w.due = some 20071030

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    increaseDate := some 20090408
    determined := true
    due := some 20071030 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2012Du12822
