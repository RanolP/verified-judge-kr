import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1996-12-19 선고 94다22927 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1996-12-19_94다22927.md` (sha256 `31f4c80ba9e2a0de…`).
문장 대장: `docs/tort766/ledger/94다22927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C94Da22927

namespace I3

/-!
## 쟁점 94다22927-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s17] 원문: "원심판결에는 채무의 승인이나 시효이익의 포기의 점에 관하여 심리를 다하지 아니하거나 이에 관한 법리를 오해한 위법이 있다 할 것이고"

**미증명** (rule_gap): 이 쟁점에서 법원이 판단한 것은 대통령·국방부장관의 담화가 채무 승인이나 시효이익의 포기가 아니라는 점뿐이다(s16, s17). 시효이익의 포기를 받는 술어가 규칙에 없다(rules_notes '규칙이 다루지 않는 것'). 또 판결문에 불법행위일, 안 날, 소 제기일을 말하는 구절이 없어 Lapsed w의 요건을 옮길 수 없다. 대법원은 원심을 파기환송했고 신의칙 위반 주장은 판단하지 않았다(s32는 반대의견).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 피해자들에 대한 국가배상채무" -/
  f1 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이로써 사법상으로 위 피해자들에 대한 국가배상채무를 승인하였다거나 또는 시효이익을 포기한 것으로 볼 수는 없다 할 것이고" -/
  a1 : ¬ w.acknowledged 19881126
  /-- [s16] 원문: "대통령에 이어 국방부장관이 위와 같은 담화를 발표하여 신고를 받기까지 하였다고 하여 그 결론이 달라지는 것은 아니라고 할 것이다" -/
  a2 : ¬ w.acknowledged 19881203

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C94Da22927
