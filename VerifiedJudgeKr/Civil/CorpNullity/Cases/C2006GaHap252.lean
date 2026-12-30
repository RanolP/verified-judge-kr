import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대전지방법원 2006-12-28 선고 2006가합252 (주식회사합병무효청구)

원문: precedent-kr `민사/하급심/대전지방법원_2006-12-28_2006가합252.md` (sha256 `18b1ae99fb7cdc8b…`).
문장 대장: `docs/corpnull429/ledger/2006가합252.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2006GaHap252

namespace I1

/-!
## 쟁점 2006가합252-1 — hold-out(사후 검증)

법원의 결론: 무효사유가 없다(본안)
[s200] 원문: "이 사건 합병비율이 현저하게 불공정하여 이 사건 합병 자체가 무효라는 점을 인정하기에 부족하고"

**미증명** (no_facts): 순환: 합병비율이 현저하게 불공정한지(ratioUnfair), 합병계약서 기재사항의 흠결이나 채무초과 회사와의 합병이라는 흠(procFlaw)이 있는지가 모두 다툰 점이고, 무효가 아니라는 결론은 이를 부정한 법원의 평가에서 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s57] 원문: "풍만제지와의 흡수합병을 종료하고 합병등기를 마쳤다" -/
  f1 : w.act = some .merger
  /-- [s56] 원문: "임시주주총회를 개최하여 참석주주 전원의 찬성으로 위 합병계약을 승인하는 결의를 하였는데" -/
  f2 : w.route = some .resolution

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .merger
    route := some .resolution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2006GaHap252
