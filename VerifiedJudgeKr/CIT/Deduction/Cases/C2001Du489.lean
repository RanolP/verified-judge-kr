import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2002-09-24 선고 2001두489 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-24_2001두489.md` (sha256 `2c951df141cdbefa…`).
문장 대장: `docs/cit19/ledger/2001두489.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2001Du489

namespace I1

/-!
## 쟁점 2001두489-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s11] 원문: "이와 같은 원심의 사실인정과 판단은 정당하고"

**미증명** (other): 다툼이 '1996 사업연도에 회수불능이 객관적으로 확정되었는가' 하나다. 그 판단을 전제로 받으면 결론을 되풀이하게 되고, 부도 3일 뒤 사업연도 종료 같은 사정을 회수불능 미확정으로 잇는 규칙이 조문·법리에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "일부인 12억 68,802,000원과 한주개발에 대한 대여금 4억 16,682,096원 및 그 미수이자 1억 43,945,708원 합계 18억 29,429,804원의 구상금 및 대여금 채권(이하 '이 사건 채권'이라 한다)을 법인세법상의 대손금으로 계상하여 손금에 산입하였으나" -/
  f1 : w.writeOff = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writeOff := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두489-2 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s15] 원문: "이와 같은 원심의 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 대표이사의 증여를 연대보증인의 책임 이행으로 볼 수 없다는 판단 하나가 다툼이다. 증여·자산수증이익과 구상불능 손실을 잇는 규칙이 없고, 그 판단을 받으면 결론을 되풀이한다.
-/

end I2

end VJK.CIT.Deduction.Cases.C2001Du489
