import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1992-12-08 선고 91다44216 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1992-12-08_91다44216.md` (sha256 `64210411153a33dc…`).
문장 대장: `docs/coown265/ledger/91다44216.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C91Da44216

namespace I1

/-!
## 쟁점 91다44216-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s8] 원문: "이 사건 대지의 공유자임을 전제로 공유물분할을 구하는 원고의 주청구를 배척하였는바, 원심이 취사한 증거관계를 기록과 대조하여 검토하면 원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (other): 순환: 상고이유 제1점에서 다툰 것이 상호명의신탁관계(구분소유적 공유)의 성립이다. 인정된 개별 사실은 구분하여 배타적으로 쓰기로 한 합의, 각자의 주택 건축, 공유지분등기, 구분된 현상 그대로의 전전매수인데, 이를 담을 필드가 없고 w.specificOwned = some true는 거기서 법원이 끌어낸 결론을 그대로 받는 것이다. 그 값을 받으면 PartitionBarred가 바로 나온다.
-/

end I1

namespace I2

/-!
## 쟁점 91다44216-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "원고의 예비적 청구를 배척한 결론에 있어서는 정당하다"

**미증명** (rule_gap): 예비적 청구는 지분권이나 보존행위가 아니라 상호명의신탁관계에서 구분 소유하기로 약정한 비율을 넘는 부분의 인도와 철거를 구한 것이고, 법원은 사실상 구분된 상태 그대로 쓰기로 합의했다는 이유로 물리쳤다. 규칙의 인도청구(DeliveryAt)는 구분소유적 공유의 내부 약정에 터 잡은 청구를 담지 않는다. 지분권에 기한 청구로 보더라도 원고와 피고의 지분이 판결문에 없어 과반수 지분권자의 관리행위(ByMajorityOwner)를 배제할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 소외인과 피고는 이 사건 대지상에 각자의 주택을 신축한 후 그와 같이 사실상 구분된 상태 그대로 각자의 특정부분을 사용하기로 합의한 사실을 엿볼 수 있으니" -/
  f1 : w.decidedForParty = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decidedForParty := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C91Da44216
