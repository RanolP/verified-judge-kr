import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 인천지방법원 1986-08-29 선고 85가합1526 (주식회사합병무효청구사건)

원문: precedent-kr `민사/하급심/인천지방법원_1986-08-29_85가합1526.md` (sha256 `b1e832990aa69ef9…`).
문장 대장: `docs/corpnull429/ledger/85가합1526.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C85GaHap1526

namespace I1

/-!
## 쟁점 85가합1526-1 — hold-out(사후 검증)

법원의 결론: 무효사유가 있다(본안)
[s11] 원문: "피고회사와 소멸회사 사이의 1985.7.1.자 합병은 무효인 합병계약에 터잡아 이루어진 것으로서 무효라 할 것이므로"

**미증명** (no_facts): 순환: Void에는 합병비율이 현저하게 불공정하다는 평가(ratioUnfair)가 필요한데, 그것이 이 쟁점에 대한 법원의 결론(s9)이다. 1주의 순자산가액 8,136원과 480원, 합병비율 1:1은 인정사실이지만 규칙에 비율 수치에서 현저한 불공정을 끌어내는 부분이 없고 World에 비율 필드도 없다. 재량기각 사유가 없다는 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "대원전기산업주식회사(이하 소멸회사라고만 한다)를 흡수합병하고" -/
  f1 : w.act = some .merger
  /-- [s7] 원문: "1985.7.1.을 합병기일로 하여 주문기재의 대원전기산업주식회사(이하 소멸회사라고만 한다)를 흡수합병하고 같은 날 합병등기를 마친" -/
  f2 : w.actOn = some 19850701

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReorgAct w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .merger
    actOn := some 19850701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C85GaHap1526
