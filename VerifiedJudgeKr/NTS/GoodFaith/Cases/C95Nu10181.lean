import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-11-14 선고 95누10181 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-14_95누10181.md` (sha256 `9f9aff6b5a26aaf7…`).
문장 대장: `docs/nts15/ledger/95누10181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu10181

namespace I1

/-!
## 쟁점 95누10181-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s14] 원문: "신의성실의 원칙이나 비과세 관행에 위배된다고 할 수 없다고 판단하였는바"

**미증명** (other): [순환-B] "일반론적 견해표명"이라는 판단 하나가 견해표명 요건의 부정이고 곧 결론이다(s13 법리를 써도 같다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1988. 5. 18.자 회신에서" -/
  f1 : w.reliedActs = [.reply]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "국세청장의 위 회신이 일반론적인 견해표명에 불과한" -/
  a1 : ¬ w.expressesView .reply

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.reply] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누10181-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s14] 원문: "비과세 관행이 성립되었다고 볼 수는 없다고 할 것"

**미증명** (other): [순환] 원고가 든 과세면제 관행은 "인정할 증거가 없다"(s14)고만 했다. 증거 없음을 그런 사정이 없다는 사실로 바꿔야 견해표명 하나만 남는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "국세청장도 원고의 질의에 대한 1988. 5. 18.자 회신" -/
  f1 : w.practiceGrounds = [.statement, .other]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.statement, .other] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C95Nu10181
