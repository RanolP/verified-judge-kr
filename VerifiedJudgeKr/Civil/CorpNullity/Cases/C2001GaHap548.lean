import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2004-08-19 선고 2001가합548 (회사분할무효)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2004-08-19_2001가합548.md` (sha256 `85d76713314a93f7…`).
문장 대장: `docs/corpnull429/ledger/2001가합548.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2001GaHap548

namespace I1

/-!
## 쟁점 2001가합548-1 — hold-out(사후 검증)

법원의 결론: 제소기간이 지났다
[s49] 원문: "원고들 보조참가인들은 모두 제척기간을 도과하여 독자적인 당사자로서 분할무효의 소를 제기할 수 없고"

**미증명** (no_facts): 분할등기일을 인정한 문장이 없다. 2000. 12. 27.은 청구취지에만 나오고 등기일이라고 하지도 않는다. 보조참가인들은 스스로 무효의 소를 낸 일이 없어 filedOn도 없다(s15의 날짜는 보조참가신청일이다). 법원은 날짜를 대지 않고 제척기간이 지났다고만 했고, 그 말을 전제로 받으면 결론 자체를 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "회사분할무효소송" -/
  f1 : w.act = some .split
  /-- [s12] 원문: "회사분할무효소송" -/
  f2 : w.form = some .nullity

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReorgAct w ∧ w.form = some .nullity := by
  exact ⟨Or.inr hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .split
    form := some .nullity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2001GaHap548
