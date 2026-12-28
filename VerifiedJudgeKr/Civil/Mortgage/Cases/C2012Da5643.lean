import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2013-07-18 선고 2012다5643 (대여금및사해행위취소)

원문: precedent-kr `민사/대법원/대법원_2013-07-18_2012다5643.md` (sha256 `0cabb9622b15af17…`).
문장 대장: `docs/mort360/ledger/2012다5643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2012Da5643

namespace I1

/-!
## 쟁점 2012다5643-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "그 피담보채권 전액을 공제할지 아니면 지분 비율에 따른 금액만을 공제할지를 따져 사해행위 여부를 판단하여야 한다"

**미증명** (court_undetermined): 법원은 채무자 지분이 부담하는 피담보채권액이 전액인지 지분 비율액인지를 정하지 않고, 물상보증인이 구상권을 행사할 수 없는 특별한 사정과 증여 당시의 시가·피담보채권액을 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채권최고액을 1억 3,000만 원으로 하는 근저당권" -/
  f1 : w.kind = some .keun
  /-- [s10] 원문: "채권최고액을 1억 3,000만 원으로 하는 근저당권" -/
  f2 : w.maxAmount = some 130000000
  /-- [s10] 원문: "채무자를 소외인, 채권최고액을 1억 3,000만 원으로 하는 근저당권(이하 ‘이 사건 근저당권’이라 한다)을 설정해 준 사실, 소외인은 2010. 3. 15. 채무초과 상태에서 자신의 유일한 재산인 이 사건 부동산 중 2분의 1 지분" -/
  f3 : w.ownerA = some .debtor
  /-- [s13] 원문: "물상보증인인 피고" -/
  f4 : w.ownerB = some .surety

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    maxAmount := some 130000000
    ownerA := some .debtor
    ownerB := some .surety }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2012Da5643
