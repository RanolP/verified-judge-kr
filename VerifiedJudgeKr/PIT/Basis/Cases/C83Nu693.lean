import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-04-24 선고 83누693 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_83누693.md` (sha256 `20013c903a47eda6…`).
문장 대장: `docs/pit96/ledger/83누693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C83Nu693

namespace I1

/-!
## 쟁점 83누693-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s8] 원문: "기준시가에 의하여 양도차익을 산출하여 양도소득세를 부과한 이 사건 과세처분을 정당하다고 판시한 원심조치에 소론과 같은 위법이 있다고 할 수 없다"

**미증명** (no_facts): Lawful w(기준시가)는 OldStandardGround w, 곧 실지거래가액이 한쪽이라도 확인되지 않는다는 것(Unclear w)이 있어야 한다(법리 presumption_rebuttable). 판결문은 신고가 없으면 기준시가에 의한다는 조문만 들어 처분을 정당하다고 했고, 이 사건에서 실지거래가액을 확인할 수 없다고 인정한 구절이 없다(s9의 '실지거래가액을 알 수 없을 때'는 조문 일반의 설명이다). 1981~1982년 법 적용과 무신고는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [s8] 원문: "소득세법 (1980.12.13 법률 제3271호) 제23조 제 4항" -/
  f2 : w.lawAsOf = some 3271
  /-- [s8] 원문: "같은법시행령(1980.12.31 대통령령 제10120호) 제170조 제 3항" -/
  f3 : w.decreeAsOf = some 10120
  /-- [s8] 원문: "원고가 이와 같은 자산양도차익예정신고나 과세표준확정신고를 하지 아니하였다는 것은 원고 스스로가 이를 자인하고 있다는 것이니" -/
  f4 : w.prelim = .none
  /-- [s8] 원문: "원고가 이와 같은 자산양도차익예정신고나 과세표준확정신고를 하지 아니하였다는 것은 원고 스스로가 이를 자인하고 있다는 것이니" -/
  f5 : w.final = .none
  /-- [s8] 원문: "기준시가에 의하여 양도차익을 산출하여 양도소득세를 부과한 이 사건 과세처분" -/
  f6 : w.assessed = .standard

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ NoFiling w := by
  refine ⟨?_, hf.f4, hf.f5⟩
  simp [OldActualEra, LawLacks, Lacks, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawAsOf := some 3271
    decreeAsOf := some 10120 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C83Nu693
