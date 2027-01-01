import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2001-11-09 선고 98두892 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-09_98두892.md` (sha256 `f01b99348b13b9d6…`).
문장 대장: `docs/adm19/ledger/98두892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C98Du892

namespace I1

/-!
## 쟁점 98두892-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s9] 원문: "연대납세의무자별 고지세액 명세서에 기재된 각 세액의 부과처분을 제외한 나머지 부분의 처분은 아예 존재하지 아니하는 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "80억 80,326,326원의 상속세를 일괄 부과한 납세고지절차상의 위법이 있다고 하여 그 처분의 취소를 구하고" -/
  f1 : w.act = some (.determination .first)
  /-- [s8] 원문: "상속세 총액(80억 80,326,326원)" -/
  f2 : w.noticeTotal = some 8080326326
  /-- [s8] 원문: "연대납세의무자별 고지세액 명세서를 첨부" -/
  f3 : w.shareSchedule = some true
  /-- [s9] 원문: "80억 80,326,326원의 상속세를 일괄 부과한 납세고지절차상의 위법이 있다고 하여 그 처분의 취소를 구하고" -/
  f4 : w.claimed = some 8080326326
  /-- [s8] 원문: "원고 2는 7억 81,943,838원" -/
  f5 : w.noticeShare = some 781943838

theorem holding (w : World) (hf : Findings w) : ExcessOverShareBarred w := by
  exact ⟨hf.f1, hf.f3, 8080326326, 781943838, hf.f2, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    noticeTotal := some 8080326326
    shareSchedule := some true
    claimed := some 8080326326
    noticeShare := some 781943838 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C98Du892
