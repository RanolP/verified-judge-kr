import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2016-02-18 선고 2015다10868_10875 (임금)

원문: precedent-kr `민사/대법원/대법원_2016-02-18_2015다10868_10875.md` (sha256 `f6861f65bce032d1…`).
문장 대장: `docs/corpnull429/ledger/2015다10868_10875.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2015Da10868_10875

namespace I1

/-!
## 쟁점 2015다10868_10875-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s28] 원문: "분할 후 존속하는 분할회사인 파산채무자 회사는 분할 전에 성립한 공익채권인 원고의 임금채권 전액에 대하여 소외 4 회사와 연대하여 변제할 책임을 진다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: rehab_public
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "분할존속회사인 파산채무자 회사" -/
  f1 : w.respondent = some .divided
  /-- [s28] 원문: "분할 전에 성립한 공익채권인 원고의 임금채권" -/
  f2 : w.debtBefore = some true
  /-- [s18] 원문: "구 소외 3 회사에 대한 회생계획에 따라 2011. 12. 19. 구 소외 3 회사의 버스판매사업 부문이 분할되어" -/
  f3 : w.route = some .rehabPlan
  /-- [s26] 원문: "동의하였다고 볼 만한 자료는 없다" -/
  f4 : w.publicConsent = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "임금채권은 채무자회생법 제179조 제1항 제10호에 정한 공익채권으로서" -/
  a1 : w.claimPublic = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SplitLiable w := by
  exact liable_of_not_limited w _ hf.f1 (Or.inl hf.f2) (not_limited_of_public w hf.f3 ha.a1 hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .divided
    debtBefore := some true
    route := some .rehabPlan
    publicConsent := some false
    claimPublic := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2015Da10868_10875
