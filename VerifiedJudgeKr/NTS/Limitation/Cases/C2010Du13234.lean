import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2012-05-09 선고 2010두13234 (제2차납세의무지정처분취소등)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2010두13234.md` (sha256 `577a7b457c774035…`).
문장 대장: `docs/nts26/ledger/2010두13234.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2010Du13234

namespace I1

/-!
## 쟁점 2010두13234-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s11] 원문: "원심의 이와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: secondary_liability
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "세광주택의 과점주주인 원고에게 세광주택의 제2차 납세의무자로 지정하는 통지를 하면서" -/
  f1 : w.liable = .secondary
  /-- [s10] 원문: "2008. 5. 28. 세광주택의 과점주주인 원고에게" -/
  f2 : w.assessed = 20080528

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고의 제2차 납세의무에 대한 부과제척기간은 빨라야 새로운 부과처분의 납부기한 다음날인 2005. 6. 1.부터" -/
  a1 : 20050601 ≤ w.secondaryArose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Within w := by
  refine ⟨w.secondaryArose, 5, .secondary hf.f1, .secondary hf.f1, ?_⟩
  rw [hf.f2]
  exact Nat.lt_of_lt_of_le (by decide) (Nat.add_le_add_right ha.a1 50000)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    liable := .secondary
    assessed := 20080528
    secondaryArose := 20050601 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨Nat.le_refl _⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2010Du13234
