import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2006-09-22 선고 2006도4842 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2006-09-22_2006도4842.md` (sha256 `b79650c1112185ee…`).
원심: 전주지방법원 2006-06-30 선고 2006노386, precedent-kr `형사/하급심/전주지방법원_2006-06-30_2006노386.md` (sha256 `a093c04224c85036…`).
문장 대장: `docs/broker33/ledger/2006도4842.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2006Do4842

namespace I1

/-!
## 쟁점 2006도4842-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s9] 원문: "앞서 본 법리에 의하면 이러한 원심판결에는 판결 결과에 영향을 미친 법률의 위반이 있다"

이 판결이 스스로 세운 법리로 증명함: fee_must_be_paid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 부동산중개업법 제38조 제1항 제1호, 제4조 제1항을 적용하여" -/
  f1 : w.charge = some .unregistered
  /-- [s9] 원문: "중개사사무소의 개설등록을 하지 아니하고" -/
  f2 : w.registered = some false
  /-- [s9] 원문: "부동산매매를 알선한 후" -/
  f3 : w.dealRole = some .intermediary
  /-- [원심 전주지방법원 2006-06-30 선고 2006노386 · a59] 원문: "이 사건 범행으로 실제 취득한 이익이 없는 사실은 인정되나"
  상급심에서 파기·배척되지 않음: 대법원은 원심의 사실인정(알선하고 수수료를 요구하였다, s9)을 그대로 두고 법 적용만 잘못이라고 하여 파기했다. 피고인이 받았다고 한 10만 원(a13)은 공소장 변경으로 공소사실에서 빠졌다(a34~a39). -/
  f4 : w.feeActuallyReceived = some false

theorem holding (w : World) (hf : Findings w) : ¬ Violation w := by
  exact not_violation_of_unpaid w hf.f1 hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .unregistered
    registered := some false
    dealRole := some .intermediary
    feeActuallyReceived := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2006Do4842
