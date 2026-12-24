import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-11-27 선고 99두10131 (법인세등및부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-27_99두10131.md` (sha256 `a60ff69222d2cf96…`).
문장 대장: `docs/nts15/ledger/99두10131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C99Du10131

namespace I1

/-!
## 쟁점 99두10131-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "신의성실의 원칙에 위배된다고 할 수 없다고 판단하였는바"

**미증명** (other): [순환-B] "일반적 해석일 뿐"이라는 판단 하나가 결론이다. 이 판결에는 회신과 처분의 선후가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "국세청장이 1996. 4. 30. 원고의 질의에 대하여 회신한" -/
  f1 : w.reliedActs = [.reply]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 용역이 부가가치세 면제대상이라는 공적인 견해를 표명한 것이라고 할 수 없으므로" -/
  a1 : ¬ w.expressesView .reply

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.reply] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C99Du10131
