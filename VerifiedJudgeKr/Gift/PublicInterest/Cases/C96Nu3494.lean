import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1997-06-13 선고 96누3494 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누3494.md` (sha256 `b751c6d5a86713cb…`).
문장 대장: `docs/gift48/ledger/96누3494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C96Nu3494

namespace I1

/-!
## 쟁점 96누3494-1 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s9] 원문: "원심의 이와 같은 사실인정과 판단은 옳고"

**미증명** (rule_gap): 다툼은 세무서장 보고가 제외의 요건인지와, 기간이 지난 뒤 신청한 소급 연장 승인이 유효한지다. 규칙에 두 개념이 없어 승인과 사용 사실만으로 목표가 서므로 증명을 취소했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사업추진 기간을 1992. 8. 9.부터 1994. 8. 8.까지로 연장한다는 취지의 승인" -/
  f1 : w.ministerRecognized = some true
  /-- [s9] 원문: "연장승인한 사업추진 기간 내에 출연받은 재산을 전부 출연목적에 사용하였으므로" -/
  f2 : w.usedWithinRecognized = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LongTermExempt w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ministerRecognized := some true
    usedWithinRecognized := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C96Nu3494
