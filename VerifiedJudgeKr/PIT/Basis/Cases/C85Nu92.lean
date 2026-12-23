import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1985-06-25 선고 85누92 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-06-25_85누92.md` (sha256 `03314e2eb45aac36…`).
문장 대장: `docs/pit96/ledger/85누92.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C85Nu92

namespace I1

/-!
## 쟁점 85누92-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준싯가에 따라 양도차익을 산출하여 한 피고의 과세처분이 정당하다고 보아 원고의 주장을 배척한 원심의 조치 는 정당하고"

이 판결이 스스로 세운 법리로 증명함: presumption_rebuttable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법 (1981.12.31 법률 제3472호) 제23조 제4항" -/
  f2 : w.lawAsOf = some 3472
  /-- [m1] 원문: "구 소득세법시행령 (1980.12.31 대통령령 제10120호) 제170조 제3항" -/
  f3 : w.decreeAsOf = some 10120
  /-- [s9] 원문: "원고가 이 사건 토지의 양도차액예정신고나 과세표준확정신고를 하지 않았고" -/
  f4 : w.prelim = .none
  /-- [s9] 원문: "원고가 이 사건 토지의 양도차액예정신고나 과세표준확정신고를 하지 않았고" -/
  f5 : w.final = .none
  /-- [s9] 원문: "그 실지거래가액을 확인할 자료가 없다" -/
  f6 : w.transferPrice = none ∨ w.acqPrice = none
  /-- [s9] 원문: "기준싯가에 따라 양도차익을 산출하여 한 피고의 과세처분" -/
  f7 : w.assessed = .standard
  /-- [s9] 원문: "이 사건 토지" -/
  f8 : w.asset = .realty

theorem holding (w : World) (hf : Findings w) : Lawful w := by
  simp only [Lawful, hf.f7]
  refine Or.inr (Or.inl ⟨?_, hf.f6, Or.inr ⟨hf.f4, hf.f5⟩⟩)
  simp [OldActualEra, LawLacks, Lacks, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawAsOf := some 3472
    decreeAsOf := some 10120 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C85Nu92
