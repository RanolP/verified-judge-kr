import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-09-29 선고 86누484 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-09-29_86누484.md` (sha256 `f37f7069824e9509…`).
문장 대장: `docs/pit96/ledger/86누484.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu484

namespace I1

/-!
## 쟁점 86누484-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "원심으로서는 원고의 이 사건 자산양도행위가 위 재산제세사무처리규정 제73조 제3항 각호에 열거하고 있는 투기거래의 유형에 해당하느냐의 여부를 따져본 다음에 이 사건 과세의 당부를 가려야 하였을 터인데"

**미증명** (court_undetermined): 대법원은 재산제세사무처리규정 제72조 제3항이 시행령과 결합해 과세의 법령상 근거가 된다고만 하고, 이 사건 양도가 그 각 호의 투기거래 유형에 해당하는지는 원심이 심리하지 않았다며 파기환송했다. 실지거래가액 과세의 당부(국세청장 지정 거래 해당 여부, 실지거래가액 확인 여부)는 판단하지 않았다. 기준시가 원칙 시기라는 점만 부분 증명했다(양도일이 판결문에 없어 법률 표기로 골랐다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "원고의 1983.3.31자 기준시가에 의한 양도차익예정신고" -/
  f1 : w.prelim = .standard
  /-- [s9] 원문: "이 사건 부동산의 취득 및 양도당시의 실지거래가액에 의한 양도차익을 계산한 다음 이를 바탕으로 이 사건 양도소득세 및 방위세부과처분을 한 것" -/
  f2 : w.assessed = .actual
  /-- [s9] 원문: "이 사건 부동산" -/
  f3 : w.asset = .realty
  /-- [m3] 원문: "소득세법(1982.12.21 법률 제3576호로 개정) 제23조 제4항" -/
  f4 : w.lawAsOf = some 3576
  /-- [m5] 원문: "소득세법시행령(1982.12.31 대통령령 제10977호로 개정) 제170조 제4항 제2호" -/
  f5 : w.decreeAsOf = some 10977
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.transferDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w := by
  exact ⟨by simp [LawHas, Has, hf.f6, hf.f4], by simp [LawLacks, Lacks, hf.f6, hf.f4], Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prelim := .standard
    assessed := .actual
    lawAsOf := some 3576
    decreeAsOf := some 10977 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C86Nu484
