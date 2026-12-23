import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2008-10-23 선고 2006두11750 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-10-23_2006두11750.md` (sha256 `1c677ccadf02d51d…`).
문장 대장: `docs/nts26/ledger/2006두11750.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2006Du11750

namespace I1

/-!
## 쟁점 2006두11750-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s16] 원문: "피고의 소외 주식회사에 대한 부과처분이 부과제척기간 7년 내인 2003. 12. 2. 이루어졌으므로 결국, 이 사건 부과처분은 적법하다고 판단하였는바, 관계 법령 및 기록에 비추어 살펴보면, 원심의 판단은 정당하고"

**미증명** (no_facts): 기산일을 정할 1996 사업연도 법인세 신고기한의 날짜를 말하는 구절이 없다(사업연도의 시작·종료일도 없다). '부과제척기간 7년 내인'은 결론 자체여서 전제로 받지 않았다. 무신고 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "소외 주식회사의 1996 사업연도 법인세 및 특별부가세에 대한 부과제척기간" -/
  f1 : w.tax = .corporate
  /-- [s16] 원문: "그 신고기한 내에 신고를 하였다고 볼 증거가 없어" -/
  f2 : w.filedInTime = false
  /-- [s16] 원문: "피고의 소외 주식회사에 대한 부과처분이 부과제척기간 7년 내인 2003. 12. 2. 이루어졌으므로" -/
  f3 : w.assessed = 20031202
  /-- [s23] 원문: "주된 납세의무자인 소외 주식회사에 대한 부과처분" -/
  f4 : w.liable = .taxpayer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NonFiling w := by
  refine ⟨hf.f2, ?_⟩
  intro ⟨h, _⟩
  rw [hf.f1] at h
  cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    filedInTime := false
    assessed := 20031202 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두11750-2 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s20] 원문: "이 사건 부과처분은 그 부과제척기간이 경과한 후 이루어진 것이라는 원고의 주장을 배척한 것은 그 이유 설시에 다소 적절하지 아니한 점은 있지만 결론에 있어서는 정당하고"

이 판결이 스스로 세운 법리로 증명함: secondary_liability
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "과점주주로서 제2차 납세의무자인 원고에 대한 이 사건 부과처분" -/
  f1 : w.liable = .secondary
  /-- [s20] 원문: "이 사건 부과처분은 이 사건 제2차 납세의무가 성립한 날로부터 5년이 경과하기 전에 이루어진 사실" -/
  f2 : w.assessed < w.secondaryArose + 50000

theorem holding (w : World) (hf : Findings w) : Within w := by
  exact ⟨w.secondaryArose, 5, .secondary hf.f1, .secondary hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    liable := .secondary }

theorem consistent : Findings model := by
  exact ⟨rfl, by decide⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2006Du11750
