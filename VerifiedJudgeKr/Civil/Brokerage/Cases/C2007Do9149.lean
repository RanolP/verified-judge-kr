import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2008-02-01 선고 2007도9149 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2008-02-01_2007도9149.md` (sha256 `d399344fe9759fe4…`).
문장 대장: `docs/broker33/ledger/2007도9149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2007Do9149

namespace I1

/-!
## 쟁점 2007도9149-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s9] 원문: "피고인이 당해 중개대상물의 거래상의 중요사항에 관하여 거짓된 언행 기타의 방법으로 중개의뢰인인 매도인의 판단을 그르치게 하였다고 볼 수 없으므로"

**미증명** (vocab_gap): 순환: 거짓된 언행이 아니라는 점과 판단을 그르치게 하지 않았다는 점이 바로 쟁점이고, 그에 관한 구절은 법원의 결론("거짓이라고 볼 수는 없는 점", "그 판단을 그르쳤다고 볼 수 없는 점")뿐이다. 인정사실(임대와 시설비 수령을 책임지겠다고 말한 뒤 부인함)에서 거짓 여부를 끌어낼 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "거래상의 중요사항에 관하여 거짓된 언행 기타의 방법으로 중개의뢰인인 매도인의 판단을 그르치게" -/
  f1 : w.charge = some .falseWords
  /-- [s9] 원문: "피고인이 위 매매를 중개하면서" -/
  f2 : w.dealRole = some .intermediary
  /-- [s9] 원문: "매도인이 이 사건 부동산을 매수인에게 6억 3,000만 원에 매도하면서" -/
  f3 : w.salePrice = some 630000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .falseWords
    dealRole := some .intermediary
    salePrice := some 630000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2007Do9149
