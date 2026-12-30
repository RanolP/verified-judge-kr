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

**미증명** (no_facts): 순환: 원고의 임금채권이 공익채권인지(claimPublic)를 상고이유가 공익채권과 회생채권의 구별기준으로 다투었고, 그 결론이 책임 제한이 미치지 않는다는 결론의 핵심 전제다. 동의가 없었다는 점도 "동의하였다고 볼 만한 자료는 없다"는 증명의 문제로만 적혀 있어 사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "분할존속회사인 파산채무자 회사" -/
  f1 : w.respondent = some .divided
  /-- [s28] 원문: "분할 전에 성립한 공익채권인 원고의 임금채권" -/
  f2 : w.debtBefore = some true
  /-- [s18] 원문: "구 소외 3 회사에 대한 회생계획에 따라 2011. 12. 19. 구 소외 3 회사의 버스판매사업 부문이 분할되어" -/
  f3 : w.route = some .rehabPlan

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w ∧ w.respondent = some .divided ∧ w.route = some .rehabPlan := by
  exact ⟨Or.inl hf.f2, hf.f1, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .divided
    debtBefore := some true
    route := some .rehabPlan }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2015Da10868_10875
