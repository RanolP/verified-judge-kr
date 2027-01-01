import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1989-10-24 선고 89누3175 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-10-24_89누3175.md` (sha256 `4d62d0b2748f7787…`).
문장 대장: `docs/pit88/ledger/89누3175.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C89Nu3175

namespace I1

/-!
## 쟁점 89누3175-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s18] 원문: "같은 취지의 원심판결은 정당"

이 판결이 스스로 세운 법리로 증명함: lease_share, withdrawal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1984.6.19." -/
  f1 : w.date = some 19840619
  /-- [s10] 원문: "소외 최인규와 나이트클럽을 동업으로 운영하기로 약정하고 소외 서주관광개발주식회사로부터 같은회사 소유의 파레스호텔 지하 1층 나이트클럽을 임차인 명의는 위 최인규로 하여 원판시 임대차계약을 체결하였다가" -/
  f2 : w.asset = some .partnershipLease
  /-- [s10] 원문: "원고들은 위 동업관계에서 탈퇴하고 그 지분합계 55퍼센트를 최 인규가 인수하였으며 그 대가로 최인규는 원고들에게 금 400,000,000원을 지급하고" -/
  f3 : w.form = some .partnershipWithdrawal

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  exact ⟨by simp [InScope, hf.f1, hf.f2], by simp [Onerous, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19840619
    asset := some .partnershipLease
    form := some .partnershipWithdrawal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C89Nu3175
