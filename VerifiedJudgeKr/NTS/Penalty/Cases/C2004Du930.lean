import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2005-11-25 선고 2004두930 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-11-25_2004두930.md` (sha256 `d50f76b640f51fb1…`).
문장 대장: `docs/nts48/ledger/2004두930.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2004Du930

namespace I2

/-!
## 쟁점 2004두930-2 — 보정용

법원의 결론: 가산세를 부과할 수 없다
[s14] 원문: "가산세 부과처분 부분은 위법하다고 한 원심의 판단은 정당"

**미증명** (rule_gap): 다툼: 유언의 효력이 미확정인 동안 상속인에게 출연분까지 신고·납부할 것을 기대할 수 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "기대하는 것은 무리"(s13)가 곧 결론이고, 유언집행자가 신고했다·효력이 미확정이었다는 사실에서 그것을 끌어내는 일반 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 상속세 과소신고·납부" -/
  f1 : w.reportedShort = true
  /-- [s13] 원문: "상속세 신고기한인 1993. 4. 29.까지" -/
  f2 : w.deadline = some 19930429

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    deadline := some 19930429 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2004Du930
