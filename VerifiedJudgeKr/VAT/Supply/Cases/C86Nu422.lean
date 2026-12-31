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

이 판결이 스스로 세운 법리로 증명함: exempt_before_completion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "신축건물 중 면세사업인 보험업의 사무실로" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "부동산임대업 등을 경영" -/
  f2 : w.business = some .rental
  /-- [s8] 원문: "원고법인의 보험업용 실사용 면적이 2,315.83평으로 증가됨으로써" -/
  f3 : w.use = some .exemptBusiness
  /-- [s8] 원문: "그 준공취득이전에 같은 신축건물로 이전하기로 예정된 특허청이 입주치 않기로 확정되어 원고법인의 보험업용 실사용 면적이 2,315.83평으로 증가됨으로써" -/
  f4 : w.exemptBeforeCompletion = true

theorem holding (w : World) (hf : Findings w) : ¬ SelfSupply w := by
  simp [SelfSupply, NoConversion, IsBuilding, hf.f1, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    use := some .exemptBusiness
    exemptBeforeCompletion := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C86Nu422
