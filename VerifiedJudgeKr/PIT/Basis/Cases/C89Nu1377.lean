import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-11-14 선고 89누1377 (양도소득세등부과처처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-14_89누1377.md` (sha256 `53cc8f0bc1b8083d…`).
문장 대장: `docs/pit96/ledger/89누1377.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu1377

namespace I1

/-!
## 쟁점 89누1377-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s17] 원문: "위와 같은 취지로 판단한 원심조치는 정당하고"

**미증명** (no_facts): 기준시가 과세의 Unlawful w에는 w.assessed = .standard와 Found w(취득·양도 실지거래가액이 모두 확인됨)가 필요하다. 판결문은 법리(소송에서 실지거래가액이 판명되면 그에 따른다)와 '원심 인정에 수긍이 간다'는 말만 적고, 피고가 이 사건에서 기준시가로 과세했다는 구절도, 실지거래가액이 판명되었다는 구절이나 금액도 적지 않았다. 실지거래가액 원칙 시기(OldActualEra w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1982.12.21. 법률 제3576호로 개정되기 전의 것) 제23조 제4항" -/
  f1 : w.lawBefore = some 3576
  /-- [m3] 원문: "구 소득세법시행령 (1982.12.31. 대통령령 제10977호로서 개정되기 전의 것) 제170조 제3항" -/
  f2 : w.decreeBefore = some 10977
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [s9] 원문: "원고의 이 사건 토지취득 및 양도" -/
  f4 : w.asset = .realty

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w := by
  simp [OldActualEra, LawLacks, Lacks, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3576
    decreeBefore := some 10977 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C89Nu1377
