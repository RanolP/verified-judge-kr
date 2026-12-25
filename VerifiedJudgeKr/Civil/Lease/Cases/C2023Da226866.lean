import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2023-12-14 선고 2023다226866 (건물인도[주택임대차보호법 제3조 제3항에 정한 ‘직원’ 및 ‘주거용 임차’의 의미가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2023-12-14_2023다226866.md` (sha256 `a31d2fc765a7759b…`).
문장 대장: `docs/lease3/ledger/2023다226866.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2023Da226866

namespace I1

/-!
## 쟁점 2023다226866-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s34] 원문: "피고가 이 사건 조항의 적용대상이 되는 법인에 해당한다고 볼 수 없으므로"

**미증명** (rule_gap): 법원은 임차인이 법인(주식회사)인데 주택을 인도받아 주민등록을 마친 사람이 대표이사 겸 사내이사여서 법 제3조 제3항의 '직원'이 아니라는 이유로 법인이 보호받는 임차인이 아니라고 했다. 법인 임차인의 대항력(법 제3조 제2항·제3항)과 '직원'의 범위는 Rules.lean이 다루지 않는다. 상대방(제3자)도 없는 사건이어서 OppRequisites의 기준일을 정할 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2019. 12. 4. 피고와 이 사건 부동산에 관하여 임대차보증금 2억 원, 차임 월 1,500만 원, 임대차기간 2019. 12. 12.부터 2021. 12. 11.까지로 하는 임대차계약을 체결하였다" -/
  f1 : w.leased = true
  /-- [s10] 원문: "임대차보증금 2억 원" -/
  f2 : w.deposit = some 200000000
  /-- [s34] 원문: "이 사건 주택을 인도받아 주민등록을 마친 소외인" -/
  f3 : w.premises = .dwelling

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 200000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2023Da226866
