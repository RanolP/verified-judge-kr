import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2025-05-29 선고 2023두41314 (부가가치세부과처분등취소청구[실제 거래의 주체가 아닌 제3자 명의로 세금계산서를 발급·수취한 경우 사실과 다른 세금계산서에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-05-29_2023두41314.md` (sha256 `0dc7cd23552055af…`).
문장 대장: `docs/nts47/ledger/2023두41314.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2023Du41314

namespace I2

/-!
## 쟁점 2023두41314-2 — 검증용(사후 검증)

법원의 결론: 결론 없음
[s61] 원문: "각 그 부과요건을 충족한 것으로 볼 소지가 크다"

**미증명** (court_undetermined): 대법원은 각 가산세 부과요건을 "충족한 것으로 볼 소지가 크다"고만 하고 파기환송했다. 옛 기록의 결론(적법)과 다르게 undetermined로 둔다.
-/

end I2

namespace I3

/-!
## 쟁점 2023두41314-3 — 검증용(사후 검증)

법원의 결론: 적법
[s71] 원문: "각 가산세에 대해서도 마찬가지로 10년의 부과제척기간이 적용된다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: penaltyFollowsBasePeriod
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s67] 원문: "일반과소신고가산세" -/
  f1 : w.kind = some .underReport
  /-- [s67] 원문: "2011, 2012사업연도 및 원고 3 회사에 대한 2008사업연도부터 2012사업연도까지의 각 일반과소신고가산세" -/
  f2 : w.penaltyOnSameBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "일련의 부정행위를 저질러 국가의 조세수입 감소를 초래하였을 뿐만 아니라 법인세 포탈의 목적도 있었으므로" -/
  a1 : w.baseFraud

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PenaltyPeriodTen w := by
  exact ⟨hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    penaltyOnSameBase := some true
    baseFraud := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2023두41314-4 — 검증용(사후 검증)

법원의 결론: 적법
[s81] 원문: "장기부과제척기간에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (rule_gap): 세금계산서 위장수취 가산세와 구 국세기본법 제26조의2①1호의2 (다)목의 10년 제척기간 규칙이 없다. 수긍된 원심의 "부정행위로 위장세금계산서를 수취"(s80)는 그 자체가 결론이라 규칙을 더해도 전제로 받기 어렵다.
-/

end I4

namespace I6

/-!
## 쟁점 2023두41314-6 — 검증용(사후 검증)

법원의 결론: 적법
[s90] 원문: "세금계산서가공발급·수취가산세에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (rule_gap): 세금계산서 가공발급·수취 가산세 규칙이 없다. 수긍된 원심의 "재화 등의 공급 없이 발급·수취"(s89)는 결론 자체다.
-/

end I6

end VJK.NTS.PenaltyKind.Cases.C2023Du41314
