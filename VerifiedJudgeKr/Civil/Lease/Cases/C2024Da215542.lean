import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2024-06-13 선고 2024다215542 (보험금)

원문: precedent-kr `민사/대법원/대법원_2024-06-13_2024다215542.md` (sha256 `71ca630f33209e73…`).
문장 대장: `docs/lease3/ledger/2024다215542.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2024Da215542

namespace I1

/-!
## 쟁점 2024다215542-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s35] 원문: "원고는 원칙적으로 주택임대차보호법에 따른 보호를 받을 수 없는 법인이고"

**미증명** (rule_gap): 법원은 임차인이 법인이어서 법 제3조 제2항·제3항의 경우가 아니면 제3조가 적용되지 않고 양수인이 임대인 지위를 당연히 승계하지도 않는다고 했다(s22·s23, s35). 법인 임차인(제3조 제2항·제3항)은 Rules.lean이 다루지 않는다. 임차인(법인)에게 주민등록이 없다는 것은 법리 문장(s22: 법인은 주민등록을 마칠 수 없다)에만 있고 인정사실 구절이 없어 registered = none으로 옮길 수 없으며, 인도일도 판결문에 없다. 대법원의 실제 쟁점(면책적 채무인수에 대한 묵시적 승낙)은 규칙 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 피고보조참가인으로부터 그가 소유하는 이 사건 아파트를 임차하는 계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결하였다" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 아파트를 임차하는 계약" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "피고보조참가인으로부터 그가 소유하는 이 사건 아파트를 임차" -/
  f3 : w.lessor = .owner
  /-- [s11] 원문: "임대차보증금은 250,000,000원이고" -/
  f4 : w.deposit = some 250000000
  /-- [s14] 원문: "같은 날 소외 1에게 소유권이전등기를 마쳐 주었다" -/
  f5 : w.rival = .transferee
  /-- [s14] 원문: "피고보조참가인은 2020. 12. 11. 소외 1에게 이 사건 아파트를 295,000,000원에 매도하는 계약(이하 ‘이 사건 매매계약’이라 한다)을 체결하고, 같은 날 소외 1에게 소유권이전등기를 마쳐 주었다" -/
  f6 : w.rivalDate = some 20201211

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 250000000
    rivalDate := some 20201211 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2024Da215542
