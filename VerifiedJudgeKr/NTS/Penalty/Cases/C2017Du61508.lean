import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2020-06-11 선고 2017두61508 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-06-11_2017두61508.md` (sha256 `e41df3dbf33b6b67…`).
문장 대장: `docs/nts48/ledger/2017두61508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2017Du61508

namespace I2

/-!
## 쟁점 2017두61508-2 — 검증용(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s24] 원문: "그 의무를 게을리한 점을 탓할 수 없는 정당한 사유가 있다고 봄이 타당하다"

**미증명** (rule_gap): 다툼: 2010두2395 판결 전에 수탁자가 납부하지 않은 것에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 견해 대립 판단(s26)은 옮겼으나 견해 대립만으로 정당한 사유가 된다는 법리는 없다. 2016두44711의 판단은 사안 적용이라 법리로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고가 이 사건 토지의 취득세 등을 신고ㆍ납부하지 아니하였다고 하더라도" -/
  f1 : w.reportedShort = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "세법 해석상 견해의 대립이 있었다고 볼 수 있다" -/
  a1 : w.viewConflict

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    viewConflict := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2017Du61508
