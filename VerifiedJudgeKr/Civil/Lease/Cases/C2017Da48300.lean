import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2018-02-13 선고 2017다48300 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2018-02-13_2017다48300.md` (sha256 `2f1fb0e770c2a7b7…`).
문장 대장: `docs/lease3/ledger/2017다48300.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2017Da48300

namespace I1

/-!
## 쟁점 2017다48300-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "나머지 각 500만 원씩을 원고에 우선하여 변제받을 수 있다고 판단한 것은 정당하다"

**미증명** (no_facts): SmallRequisites w에는 임대차계약 체결·주거용 건물(LeaseCovered), 경매신청 등기 전의 인도·주민등록(AuctionTimely)이 필요한데 판결문에는 피고들의 계약, 인도일, 주민등록일, 경매신청 등기일, 보증금, 소재지를 말하는 구절이 없다. 대법원은 시행령 부칙 경과규정이 확정일자 임차인과의 사이에서도 상대적으로 적용된다는 법리만 판단했다. 또 상대방인 '확정일자 임차인'은 Rival의 어느 값에도 들어맞지 않아 rival도 옮기지 못했다(어휘 공백). 이 쟁점의 실제 판단 대상인 '우선변제를 받을 보증금 중 일정액'(2,000만 원/2,500만 원)은 규칙이 다루지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "소액임차인인 피고들과 확정일자 임차인인 원고 사이에서는" -/
  a1 : w.smallInGap

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : w.rival ≠ .secured → SmallTenant w := by
  intro h
  exact Or.inr ⟨h, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    smallInGap := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2017Da48300
