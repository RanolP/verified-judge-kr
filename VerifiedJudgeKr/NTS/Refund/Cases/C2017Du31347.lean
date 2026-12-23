import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2022-03-31 선고 2017두31347 (법인세징수처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2022-03-31_2017두31347.md` (sha256 `4493cca2ec5322a0…`).
문장 대장: `docs/nts45/ledger/2017두31347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2017Du31347

namespace I1

/-!
## 쟁점 2017두31347-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s25] 원문: "원고 다우코닝코리아의 경정청구를 후발적 경정청구로서 적법하다고 볼 수 없다는 취지로 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2013. 9. 10. 피고에게 이 사건 증권거래세의 환급을 구하는 취지의 경정청구를 하였다" -/
  f1 : w.claimDate = some 20130910
  /-- [s18] 원문: "이 사건 증권거래세의 환급을 구하는 취지의 경정청구" -/
  f2 : w.levy = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "구 국세기본법(2015. 12. 15. 법률 제13552호로 개정되기 전의 것) 제45조의2 제2항 제2호가 정한 ‘소득이나 그 밖의 과세물건의 귀속을 제3자에게로 변경시키는 결정 또는 경정이 있을 때’ 등의 후발적 경정청구 사유가 없으므로" -/
  a1 : ¬ Ground w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ SubsequentOk w := by
  have _ := hf.f1
  exact not_subsequent_of_not_ground w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20130910
    levy := .other }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨?_⟩⟩
  intro h
  exact h.1

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2017Du31347
