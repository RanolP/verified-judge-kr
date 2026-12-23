import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2003-07-08 선고 2001두9776 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-07-08_2001두9776.md` (sha256 `6f6d0fa80c5c1694…`).
문장 대장: `docs/nts26/ledger/2001두9776.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2001Du9776

namespace I1

/-!
## 쟁점 2001두9776-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심판결에는 토지거래허가구역 내의 토지의 양도소득세 부과 제척기간에 대한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 기산일에 관한 원심의 법리(1991. 6. 1. 기산, 1996. 5. 31. 만료)가 틀렸다고 하여 파기환송했을 뿐, 이 사건 처분이 기간 안인지 스스로 결론 내지 않았다. 부과처분일을 말하는 구절도 판결문에 없다. 옛 추출은 withinPeriod로 적었으나(기산일 1999. 6. 1.과 원심 선고일에서 추정) 판결문에 그 결론 문장이 없어 undetermined로 옮겼다. 대법원 법리에 따른 기산일(1999. 6. 1.)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 토지 중 원고의 공유지분에 관한 양도소득세 부과" -/
  f1 : w.tax = .income
  /-- [s7] 원문: "이 사건 토지 중 원고의 공유지분에 관한 양도소득세 부과" -/
  f2 : w.levy = .principal
  /-- [s7] 원문: "이 사건 토지 중 원고의 공유지분에 관한 양도소득세 부과" -/
  f3 : w.liable = .taxpayer
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "양도인은 토지거래계약이 확정적으로 유효가 된 다음 연도 5. 1.부터 5. 31.까지 구 소득세법 제110조 제1항 소정의 과세표준확정신고를 하여야 하고" -/
  a1 : w.filingDue = 19990531

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StartsOn w 19990601 := by
  exact startsOn_filing w 19990531 19990601 hf.f3 (Or.inl hf.f2) (by simp [ReturnTax, hf.f1]) hf.f4 ha.a1 (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filingDue := 19990531 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2001Du9776
