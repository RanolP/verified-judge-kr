import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1987-02-10 선고 86누422 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-10_86누422.md` (sha256 `648425b50d856f9c…`).
문장 대장: `docs/vat6/ledger/86누422.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C86Nu422

namespace I1

/-!
## 쟁점 86누422-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s8] 원문: "이를 재화의 자가공급으로 볼 수 없고"

**미증명** (rule_gap): 다툼은 준공 전에 면세사업용으로 바꾼 부분이 '과세사업용으로 취득해 면세사업에 전용'한 것인지다. 준공취득 전에 면세사업용으로 확정한 건물을 빼는 규칙(NoConversion의 exemptBeforeCompletion)은 2026-12-25에 넣었다. 이 대장에는 그 사실을 옮기지 않았고 상태를 바꾸지 않았다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 있던 규칙(exemptBeforeCompletion)의 직접 근거가 이 판결의 사건 적용 문장(s8)뿐이고, 91누13229는 준공 전 확정을 말하지 않는다. 법원의 둘째 이유(면적비율로 세액을 재계산해 납부)도 규칙에 없다. 옮길지는 앞선 검토대로 사람이 정한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "신축건물 중 면세사업인 보험업의 사무실로" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "부동산임대업 등을 경영" -/
  f2 : w.business = some .rental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C86Nu422
