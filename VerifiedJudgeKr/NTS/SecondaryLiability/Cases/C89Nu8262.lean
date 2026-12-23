import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1990-04-27 선고 89누8262 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-27_89누8262.md` (sha256 `d0510e0a8ac0d0c6…`).
문장 대장: `docs/nts39/ledger/89누8262.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C89Nu8262

namespace I1

/-!
## 쟁점 89누8262-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "경험칙에 어긋나는 증거판단에 의하여 사실인정을 그르친 위법이 있는 것이고, 심리를 다하지 아니한 잘못도 있다고 하여야 할 것이다"

**미증명** (court_undetermined): 대법원은 원고가 형식상 주주일 뿐이라는 원심의 사실인정이 채증법칙에 어긋나고 심리가 미진하다고 하여 파기환송했을 뿐, 원고가 과점주주로서 제2차 납세의무를 지는지는 확정하지 않았다. 원심의 '형식상 주주' 인정은 파기되어 전제로 쓸 수 없고, s10의 '진정한 주주 … 사실을 확인한 뚜렷한 자료'는 증거 평가이지 대법원의 사실 확정이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "주식회사 환희문구의 주주명부에 원고가 그 발행주식 가운데 15퍼센트를" -/
  f1 : w.role = .shareholder
  /-- [s7] 원문: "주주명부에 원고가 그 발행주식 가운데 15퍼센트를" -/
  f2 : ({ rel := .self, bp := 1500, status := .registered } : Holder) ∈ w.holders

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 1500, status := .registered }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C89Nu8262
