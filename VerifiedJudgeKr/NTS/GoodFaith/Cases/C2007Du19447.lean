import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2010-04-29 선고 2007두19447 (주민세등부과처분취소·법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-04-29_2007두19447_19454.md` (sha256 `718f280a2b52aeca…`).
문장 대장: `docs/nts15/ledger/2007두19447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2007Du19447

namespace I1

/-!
## 쟁점 2007두19447-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s22] 원문: "신의성실의 원칙이 적용된다고 할 수 없다"

**미증명** (other): [순환-B] 회신이 일반론적 견해표명인지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "재정경제부장관이 2003. 12. 12." -/
  f1 : w.reliedActs = [.reply]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "일반론적인 견해표명에 불과하므로" -/
  a1 : ¬ w.expressesView .reply

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.reply] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2007Du19447
