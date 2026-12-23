import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1999-06-11 선고 99다3143 (구상금)

원문: precedent-kr `민사/대법원/대법원_1999-06-11_99다3143.md` (sha256 `92d7cf31abaf0617…`).
문장 대장: `docs/tort766/ledger/99다3143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C99Da3143

namespace I2

/-!
## 쟁점 99다3143-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s19] 원문: "원심으로서는 소외 1이 손해 및 가해자를 안 때가 언제인지를 심리하여 그 소멸시효가 완성되었는지 여부를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 대법원은 물적 손해 보험금 부분에 관해 원고가 보험자대위로 취득한 것은 구상권이 아니라 소외 1의 손해배상채권 자체이므로 소외 1이 손해 및 가해자를 안 때부터 3년 시효가 진행한다고만 하고, 안 때가 언제인지와 시효 완성 여부는 원심이 심리하지 않았다며 파기환송했다(s18-s20). 시효 완성 여부의 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 소를 제기한 1997. 8. 9." -/
  f1 : w.claimDate = some 19970809
  /-- [s8] 원문: "피고 동양화재해상보험 주식회사" -/
  f2 : w.debtor = .privateParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19970809
    debtor := .privateParty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C99Da3143
