import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2016-02-18 선고 2014다31806 (설계용역대금등)

원문: precedent-kr `민사/대법원/대법원_2016-02-18_2014다31806.md` (sha256 `d9a8fe574b60408c…`).
원심: 서울고등법원 2014-03-27 선고 2013나31696, precedent-kr `민사/하급심/서울고등법원_2014-03-27_2013나31696.md` (sha256 `a74907b506b82c2f…`).
문장 대장: `docs/corpnull429/ledger/2014다31806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2014Da31806

namespace I1

/-!
## 쟁점 2014다31806-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s22] 원문: "공익채권자인 원고의 동의가 없는 이상 그 규정이 원고에게 효력이 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: rehab_public
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 회생계획은 공익채권자인 원고에 대한 피고들의 연대책임을 면제하고" -/
  f1 : w.route = some .rehabPlan
  /-- [s22] 원문: "공익채권자인 원고의 동의가 없는 이상" -/
  f2 : w.publicConsent = some false
  /-- [원심 서울고등법원 2014-03-27 선고 2013나31696 · a39] 원문: "분할신설회사 피고 2 회사"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a41), 상고이유는 계약의 가분성·미이행 쌍무계약인지(제1점)와 회생계획의 연대책임 면제가 공익채권자에게 미치는지(제2점)뿐이어서 계약일과 분할 경위는 다투어지지 않았다. -/
  f3 : w.respondent = some .recipient
  /-- [원심 서울고등법원 2014-03-27 선고 2013나31696 · a24] 원문: "는 2010. 4. 23. 전자제품 제조 판매업 등을 영위하던 법인인 구 □□□ 주식회사"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a41), 상고이유는 계약의 가분성·미이행 쌍무계약인지(제1점)와 회생계획의 연대책임 면제가 공익채권자에게 미치는지(제2점)뿐이어서 계약일과 분할 경위는 다투어지지 않았다. -/
  f4 : w.basisBefore = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "공익채권자인 원고" -/
  a1 : w.claimPublic = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SplitLiable w := by
  exact ⟨Or.inr (Or.inl hf.f4), .recipient, hf.f3, Or.inr (not_limited_of_public w hf.f1 ha.a1 hf.f2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    route := some .rehabPlan
    publicConsent := some false
    claimPublic := some true
    respondent := some .recipient
    basisBefore := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2014Da31806
