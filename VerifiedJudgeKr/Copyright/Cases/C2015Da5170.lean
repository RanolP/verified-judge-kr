import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2016-10-27 선고 2015다5170 (해고무효확인등)

원문: precedent-kr `민사/대법원/대법원_2016-10-27_2015다5170.md` (sha256 `c79d41279247e0a8…`).
문장 대장: `docs/copyright/ledger/2015다5170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2015Da5170

namespace I1

/-!
## 쟁점 2015다5170-1 — 검증용(사후 검증)

법원의 결론: 저작권 침해 성립 여부가 아닌 쟁점(손해액·계약 해석·절차·다른 법령)
[s36] 원문: "이 사건 논문 중 소외 1의 선행 저술을 출처표시 없이 인용한 부분에는 표절이 성립하고, 소외 1이 이에 동의하였더라도 표절의 성립에 영향이 없으며, 설령 이 사건 논문에 인용된 소외 1의 저서가 원고와 소외 1의 공저이더라도 그 인용된 부분과 정도에 비추어 표절의 성립에 영향이 없다."

이 판결이 스스로 세운 법리로 증명함: plagiarism_uncited
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "본문에서는 소외 1의 저서 4권을 출처표시 없이 인용하였고" -/
  f1 : w.othersTextUncitedInBody
  /-- [s27] 원문: "‘표절’을 ‘타인의 아이디어, 연구내용·결과 등을 정당한 승인 또는 인용 없이 도용하는 행위’로 규정하고 있었고" -/
  f2 : w.guidelineThenBannedUncitedUse

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "원고의 저술과 소외 1의 저술을 구별하기 어려운 부분이 상당한 정도에 이른다" -/
  a1 : w.indistinguishablePartSubstantial

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Plagiarism w := by
  exact .uncitedInBody hf.f1 ha.a1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    othersTextUncitedInBody := True
    guidelineThenBannedUncitedUse := True
    indistinguishablePartSubstantial := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다5170-2 — 검증용(사후 검증)

법원의 결론: 저작권 침해 성립 여부가 아닌 쟁점(손해액·계약 해석·절차·다른 법령)
[s59] 원문: "나아가 원심판결 이유와 기록에 의하여 알 수 있는 다음과 같은 사정, 즉 ① 이 사건 논문 중 소외 1의 저서와 원고의 석사학위 논문을 출처표시 없이 인용한 부분이 상당량에 이르고 그 내용에 주요 부분도 포함되어 있는 점, ② 피고가 부연구위원을 채용하면서 제출서류로 박사학위 논문을 요구한 것은 단순히 학위 수여 사실을 확인하기 위함이 아니라 그에 상응하는 연구능력과 전문지식을 갖추었는지를 심사하기 위한 것인데, 채용 심사 당시 원고에게 박사학위 소지자라는 것 이외에 별다른 경력이 없어 원고의 업무능력을 판단할 수 있는 자료로는 이 사건 논문이 유일하였으므로, 피고가 사전에 이 사건 논문의 하자를 알았더라면 원고와 고용계약을 체결하지 아니하였거나 적어도 같은 조건으로는 계약을 체결하지 아니하였을 것으로 보이는 점, ③ 원고가 피고에게 고용되어 피고 산하 건축도시정보센터의 센터장 직무대리 역할을 수행한 기간 동안 연구보고서 발간이 지체되는 등으로 피고의 업무에 차질을 빚기도 한 점, ④ 원고의 이 사건 논문 표절은 2012년 국무총리실 특별감사의 대상이 됨으로써 국책연구기관으로서 피고의 위상 및 신뢰도에 악영향을 미친 점, ⑤ 이 사건 논문에 대한 표절 의혹이 제기되자 원고는 소외 1과 함께 이 사건 수정 논문을 ○○대학교 등에 제출하여 이 사건 논문과 교체하면서 종전의 인준지를 그대로 사용하는 등 연구윤리상 허용되지 아니하는 행위까지 한 점 등을 앞서 본 법리에 비추어 살펴보면, 원고에게는 사회통념상 피고와 고용관계를 계속할 수 없을 정도로 책임 있는 사유가 있고, 앞서 본 해고사유를 이유로 원고를 해고하는 것이 채용 당시 및 그 이후의 제반 사정에 비추어 사회통념상 현저히 부당하지 아니한 경우로 볼 여지가 충분하다 할 것이다."

**미증명** (court_undetermined): 해고의 정당성은 여러 사정의 종합이고 대법원은 '볼 여지가 충분'하다며 심리미진으로 환송했다.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2015Da5170
