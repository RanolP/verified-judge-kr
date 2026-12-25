import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1993-12-28 선고 93누18945 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-28_93누18945.md` (sha256 `81745d79d4047192…`).
문장 대장: `docs/nts15/ledger/93누18945.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C93Nu18945

namespace I1

/-!
## 쟁점 93누18945-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이다
[s12] 원문: "신의성실의 원칙상 허용될 수 없다"

**미증명** (other): [순환] 견해표명·귀책사유·반하는 처분이 모두 다툼이고 규칙은 판단을 묶기만 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "상속세신고를 할 필요가 없다는 말을 하며 위 명세표까지 교부하여 주므로" -/
  f1 : w.reliedActs = [.reply]
  /-- [s8] 원문: "원고들은 이에 따라 상속세신고를 하지 아니한" -/
  f2 : w.actMotive = some .reliance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "과세관청이 납세자인 원고들에게 신뢰의 대상이 될만한 공적인 견해를 표시하여" -/
  a1 : w.expressesView .reply
  /-- [s12] 원문: "원고들이 귀책사유가 없이" -/
  a2 : w.noFault
  /-- [s12] 원문: "원고들의 이익을 침해하는" -/
  a3 : w.contraryDisposition

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.reply]
    actMotive := some .reliance
    expressesView := fun _ => True
    noFault := True
    contraryDisposition := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C93Nu18945
