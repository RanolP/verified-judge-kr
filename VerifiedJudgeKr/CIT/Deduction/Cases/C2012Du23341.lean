import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2014-08-20 선고 2012두23341 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2014-08-20_2012두23341.md` (sha256 `e766a37803168f3a…`).
문장 대장: `docs/cit19/ledger/2012두23341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2012Du23341

namespace I1

/-!
## 쟁점 2012두23341-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s14] 원문: "원심판결 이유를 앞서 본 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당하고"

**미증명** (other): 다툼은 자문료가 사업 관련·수익 관련 비용인가, 용역이 실제 제공되었는가이다. 판단 문장이 손비 정의의 부정과 증명 부족을 함께 말할 뿐이어서 받으면 순환이고, 용역 부존재를 인정한 사실 문장은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 HII의 100% 출자로 설립된 미국법인인 Herbalife International of America, Inc(이하 ‘HIAI’라 한다)와 사이에 경영자문서비스 계약을 체결한 후 다단계판매업에 필요한 마케팅, 전산시스템, 다단계판매원의 관리 및 회계·재무지원 등의 용역서비스에 대한 대가로 HIAI에 경영자문료를 지급하여 온 사실" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2012Du23341
