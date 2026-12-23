import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2024-10-25 선고 2024다249378 (구상금)

원문: precedent-kr `민사/대법원/대법원_2024-10-25_2024다249378.md` (sha256 `c0f558f09a50b6b4…`).
문장 대장: `docs/lease3/ledger/2024다249378.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2024Da249378

namespace I1

/-!
## 쟁점 2024다249378-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s37] 원문: "진흥원은 원칙적으로 주택임대차보호법에 따른 보호를 받을 수 없는 법인이고"

**미증명** (rule_gap): 법원은 임차인(진흥원)이 법인이어서 법 제3조 제2항·제3항의 경우가 아니면 제3조가 적용되지 않고 양수인이 임대인 지위를 당연히 승계하지도 않는다고 했다(s26·s27, s37). 법인 임차인(제3조 제2항·제3항)은 Rules.lean이 다루지 않는다. 임차인에게 주민등록이 없다는 것은 법리 문장(s26)에만 있고 인정사실 구절이 없으며, 인도일도 판결문에 없다. 대법원의 실제 쟁점(면책적 채무인수에 대한 묵시적 승낙)은 규칙 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각각 임대차보증금 86,000,000원, 임대차기간 2017. 7. 10.부터 2019. 7. 31.까지로 정하여 임차하는 내용의 임대차계약을 체결하였다" -/
  f1 : w.leased = true
  /-- [s9] 원문: "각각 임대차보증금 86,000,000원" -/
  f2 : w.deposit = some 86000000
  /-- [s9] 원문: "대구 동구 (주소 생략)(명칭 생략)△△△동□□□호" -/
  f3 : w.site = some .metro
  /-- [s12] 원문: "소외인은 2019. 5. 24. 이 사건 □□□호에 관하여, 2019. 5. 27. 이 사건 ◇◇◇호에 관하여 각각 이 사건 매매계약을 원인으로 한 소유권이전등기를 마쳤다" -/
  f4 : w.rival = .transferee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 86000000
    site := some .metro }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2024Da249378
