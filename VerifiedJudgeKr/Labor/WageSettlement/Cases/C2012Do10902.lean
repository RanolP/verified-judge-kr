import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2013-12-26 선고 2012도10902 (근로기준법위반(인정된죄명:근로자퇴직급여보장법위반))

원문: precedent-kr `형사/대법원/대법원_2013-12-26_2012도10902.md` (sha256 `c7b3f1dd83576e19…`).
문장 대장: `docs/wage36/ledger/2012도10902.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2012Do10902

namespace I1

/-!
## 쟁점 2012도10902-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문은 퇴직급여법 적용 여부를 가르는 상시 근로자 수(5인 이상)만 판단했다. 공소외 2의 퇴직, 퇴직금 지급의무, 14일 이내 미지급, 피고인이 사업주인지 대표자인지를 말하는 인정사실 구절이 없다. 상시 근로자 수와 법 적용 범위는 World에 어휘가 없어 옮기지 못했다(vocab_gap도 겹친다).
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공소외 1, 2, 3을 상용근로자로 고용하면서" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    worker := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2012Do10902
