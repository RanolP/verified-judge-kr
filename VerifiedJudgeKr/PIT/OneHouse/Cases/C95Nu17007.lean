import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1996-09-06 선고 95누17007 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-09-06_95누17007.md` (sha256 `3fc8054aaf9bb13b…`).
문장 대장: `docs/pit_onehouse/ledger/95누17007.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu17007

namespace I1

/-!
## 쟁점 95누17007-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "이를 1세대 1주택으로서 양도소득세 비과세대상이 되는 이 사건 주택 및 이에 부수하는 토지로 볼 수 없다 고 판단한 원심의 조치는 기록 및 관계 법령의 규정에 비추어 보면 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: right_not_house
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소득세법(1990. 12. 31. 법률 제4281호로 개정되기 전의 것, 이하 법이라 한다)" -/
  f1 : w.lawBefore = some 4281
  /-- [s9] 원문: "같은법시행령(1990. 12. 31. 대통령령 제13194호로 개정되기 전의 것, 이하 영이라 한다)" -/
  f2 : w.decreeBefore = some 13194
  /-- [s9] 원문: "고양·일산지구 택지 231㎡(약 70평임)를 유상으로 공급받을 수 있는 권리(이하 이주자택지분양권이라 한다)를 부여받은 사실, 한편 원고는 1990. 7. 10. 위 이주자택지분양권을 소외인에게 금 53,000,000원에 매도하고" -/
  f3 : w.subject = .right
  /-- [s9] 원문: "위 이주자택지분양권을 소외인에게 금 53,000,000원에 매도하고" -/
  f4 : w.price = some 53000000

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_subject
  simp [SubjectOk, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 13194
    subject := .right
    price := some 53000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu17007
