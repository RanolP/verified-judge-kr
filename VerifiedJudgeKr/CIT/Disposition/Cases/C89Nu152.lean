import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1990-02-13 선고 89누152 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-13_89누152.md` (sha256 `a264c6f2f9f0bf63…`).
문장 대장: `docs/cit67/ledger/89누152.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C89Nu152

namespace I2

/-!
## 쟁점 89누152-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "익금산입에 관한 법리오해와 심리미진 및 증거가치판단 잘못"

**미증명** (court_undetermined): 부외차입 현금이 법인 사업(개발비·운영자금)에 쓰였는지를 증거가치판단 잘못·심리미진으로 환송했다. 특별한 사정의 부존재는 확정되지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이와 같은 법인의 수익으로서 장부에 기장되지 아니한 금액" -/
  f1 : w.booking = some .omittedBorrowing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .omittedBorrowing }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C89Nu152
