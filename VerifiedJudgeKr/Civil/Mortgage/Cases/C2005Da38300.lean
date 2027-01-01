import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2007-04-26 선고 2005다38300 (청구이의)

원문: precedent-kr `민사/대법원/대법원_2007-04-26_2005다38300.md` (sha256 `fee8adfacb883b59…`).
문장 대장: `docs/mort360/ledger/2005다38300.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2005Da38300

namespace I1

/-!
## 쟁점 2005다38300-1 — 보정용

법원의 결론: 그 채권은 (판결이 든 확정 시점을 기준으로) 근저당권으로 담보된다
[s11] 원문: "위 원본채권뿐만 아니라 그에 대한 이자 및 지연손해금 채권까지 담보한다고 판단하였는바, 앞서 본 법리에 비추어 보면, 위와 같은 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: accessory, fix_reorg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "동양정밀에 대한 회사정리절차가 개시되어" -/
  f1 : w.happened .reorganization = some true
  /-- [s11] 원문: "회사정리절차가 개시되어 그 원본채권이 확정되었더라도" -/
  f2 : w.arisenAfter .reorganization = some false
  /-- [s11] 원문: "위 회사채지급보증계약에 따른 채무 등 동양정밀과 피고 사이의 계속적 거래관계에서 발생하는 채무를 담보하기 위하여 동양정밀 소유의 부동산들에 대하여 근저당권을 설정해 주었고" -/
  f3 : w.securedFor = some true
  /-- [s11] 원문: "회사정리절차가 개시되어 그 원본채권이 확정되었더라도, 이 사건 부동산에 대한 피고의 근저당권은 원칙적으로 위 원본채권뿐만 아니라 그에 대한 이자 및 지연손해금 채권까지" -/
  f4 : w.accessoryAfterFix = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.reorgKeepsOpen → AccessorySecuredAt w .reorganization := by
  exact fun hn => ⟨hf.f4, Or.inl hf.f3, ⟨Or.inr hf.f1, hn⟩, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    happened := fun c => if c = .reorganization then some true else none
    arisenAfter := fun c => if c = .reorganization then some false else none
    securedFor := some true
    accessoryAfterFix := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005다38300-2 — 보정용

법원의 결론: 근저당권의 소멸(말소)을 구할 수 없다
[s13] 원문: "위 배당으로 인하여 원고의 피고에 대한 정리계획에 따른 채무가 소멸되었다고는 볼 수 없다고 판단하였는바"

**미증명** (rule_gap): 일반 법리(s12)는 남은 피담보채권이 채권최고액을 넘을 때를 말한다. 이 사건에서 넘는다고 한 것은 원고 자신의 정리계획으로 줄어든 책임한도(s13, s15)이고, 최고액 100억 원을 넘는다는 인정은 없다. 줄어든 한도에도 같은 법리를 쓰는 것은 이 사건 적용(s13)뿐이라 규칙으로 만들지 않았다. 채무자 재산의 배당으로 채무 일부가 소멸해도 잔존 채권이 책임한도를 넘는 한 제3취득자의 책임은 줄지 않는다는 법리와, 정리계획으로 감축된 책임한도(원금 35억 원과 이자)를 담는 규칙이 없다. 배당액과 잔존 채권액도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 그 중 일부 부동산(이하 ‘이 사건 부동산’이라고 한다)을 양수하였는바" -/
  f1 : w.party = some .acquirer
  /-- [s13] 원문: "종래 근저당권의 채권최고액인 100억 원" -/
  f2 : w.maxAmount = some 10000000000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.debtAssumed = some false → LimitedToMax w := by
  exact fun h => Or.inr ⟨hf.f1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .acquirer
    maxAmount := some 10000000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2005Da38300
