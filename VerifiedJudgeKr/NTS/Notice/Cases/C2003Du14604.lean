import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2005-10-07 선고 2003두14604 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-10-07_2003두14604.md` (sha256 `262e1f4f15ec11a8…`).
문장 대장: `docs/ntc9/ledger/2003두14604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2003Du14604

namespace I2

/-!
## 쟁점 2003두14604-2 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s13] 원문: "그 과세처분은 취소의 대상이 된다고 판단한 것은 정당하고"

**미증명** (rule_gap): 납부기한을 고지일 이전 날짜(1999. 1. 31.)로 적은 것이 납부기한 기재 누락과 같다는 일반 법리나 조문 근거가 판결에 없다. 판결의 법리(s12)는 "누락"만 말한다. 과거 날짜 기재를 누락으로 볼지는 사람이 정할 해석이라 규칙을 만들지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 2001. 9. 14. 이 사건 증액경정처분을 하면서" -/
  f1 : w.noticeDate = some 20010914

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := some 20010914 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C2003Du14604
