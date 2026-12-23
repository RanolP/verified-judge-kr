import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2010-01-28 선고 2007두20959 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-28_2007두20959.md` (sha256 `743316e43742a97d…`).
문장 대장: `docs/nts26/ledger/2007두20959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2007Du20959

namespace I1

/-!
## 쟁점 2007두20959-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "이러한 원심판결에는 국세의 부과제척기간에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이므로"

**미증명** (court_undetermined): 대법원은 부정행위 포탈(10년)은 아니라고 보았지만, 소외 1이 1998 과세연도 종합소득세 과세표준신고서를 법정신고기한 안에 제출했는지(무신고 7년인지 5년인지)는 정하지 않고 원심을 파기환송했다. 기산일 1999. 6. 1.도 원심 판단을 소개하는 문장에 양보절("진행되더라도")로만 나온다. 10년 요건(부정행위 포탈, 2012년 이후 소득처분 특례)에 해당하지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원천납세의무자인 소외 1의 소득세에 대한 부과제척기간" -/
  f1 : w.tax = .income
  /-- [s21] 원문: "원천납세의무자인 소외 1의 소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s21] 원문: "원천납세의무자인 소외 1의 소득세에 대한 부과제척기간" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "2005. 4. 4. 소외 8 회사에게 소득금액변동통지" -/
  f4 : w.assessed = 20050404
  /-- [s14] 원문: "2005. 4. 2. 이 사건 횡령금을 소외 1에 대한 상여로 소득처분" -/
  f5 : w.disposedOn = some 20050402

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "‘납세자가 사기 기타 부정한 행위로써 국세를 포탈한 경우’에 해당하지 않는다고 봄이 상당하고" -/
  a1 : ¬ FraudEvasion w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w := by
  exact fun h => h.elim ha.a1 (not_disposedLong_of_before w 20050402 hf.f5 (by decide))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20050404
    disposedOn := some 20050402 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h.1⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두20959-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "이러한 원심판결에는 국세의 부과제척기간에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이므로"

**미증명** (court_undetermined): 원천징수의무가 성립하는지는 원천납세의무자 소외 1의 소득세가 제척기간 도과로 소멸했는지(쟁점 1)에 달려 있는데, 대법원은 신고서 제출 여부를 정하지 않고 파기환송했다. 원천납세의무자의 소득세가 소멸하면 원천징수의무도 성립하지 않는다는 법리(s17)와 원천징수의무자에 대한 기간은 규칙에도 없다. 징수처분일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 횡령금에 대한 원천징수분 근로소득세 채권" -/
  f1 : w.tax = .income
  /-- [s14] 원문: "이 사건 횡령금에 대한 원천징수분 근로소득세 채권" -/
  f2 : w.liable = .withholder
  /-- [s14] 원문: "2005. 4. 2. 이 사건 횡령금을 소외 1에 대한 상여로 소득처분" -/
  f3 : w.disposedOn = some 20050402

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    liable := .withholder
    disposedOn := some 20050402 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2007Du20959
