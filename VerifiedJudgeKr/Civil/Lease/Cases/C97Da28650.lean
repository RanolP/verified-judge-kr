import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1998-09-25 선고 97다28650 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1998-09-25_97다28650.md` (sha256 `c8a3512c21a17b74…`).
문장 대장: `docs/lease3/ledger/97다28650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C97Da28650

namespace I1

/-!
## 쟁점 97다28650-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "위 법원이 피고의 배당요구를 받아들여 작성한 이 사건 배당표는 정당하다고 판단하였는바, 위 법리에 비추어 보면 이러한 원심 판단은 옳다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: merger_ends_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 1994. 10. 10. 이 사건 부동산의 전 소유자인 소외 주식회사 세진건설과의 사이에 보증금은 금 20,000,000원, 기간은 같은 달 20.부터 1996. 10. 25.로 하는 내용의 임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s10] 원문: "그 무렵 이 사건 부동산에 입주한 다음 1994. 11. 16. 전입신고를 마치고" -/
  f2 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19941116
  /-- [s10] 원문: "1994. 11. 16. 전입신고를 마치고" -/
  f3 : w.registered = some 19941116
  /-- [s10] 원문: "1994. 11. 16. 전입신고를 마치고 같은 달 28. 임대차계약서상에 확정일자를 받은 사실" -/
  f4 : w.fixedDate = some 19941128
  /-- [s10] 원문: "원고가 소외인 소유의 이 사건 부동산에 관하여 1995. 1. 9. 설정된 채권최고액 금 45,000,000원의 근저당권에 기하여 임의경매를 신청함" -/
  f5 : w.rival = .secured
  /-- [s10] 원문: "1995. 1. 9. 설정된 채권최고액 금 45,000,000원의 근저당권" -/
  f6 : w.rivalDate = some 19950109
  /-- [s10] 원문: "보증금은 금 20,000,000원" -/
  f7 : w.deposit = some 20000000
  /-- [s10] 원문: "1996. 8. 27. 이 사건 부동산을 낙찰받아 1996. 10. 1. 그 낙찰대금을 납부한 사실" -/
  f8 : w.tenantBoughtOn = some 19961001

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "대항력을 갖춘 임차인인 피고" -/
  a1 : Housing w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriRequisites w ∧ EndedByMerger w := by
  obtain ⟨x, hx, hle⟩ := hf.f2
  have he : EffectiveBefore w 19950109 :=
    effective_intro w 19950109 x 19941116 hx hf.f3 (by omega) (by decide)
  exact ⟨⟨⟨hf.f1, ha.a1⟩, Or.inr ⟨Or.inl hf.f5, 19950109, hf.f6, ⟨he, 19941128, hf.f4, by decide⟩, fun _ => by decide⟩⟩, perfected_of_effective w _ he, 19961001, hf.f8⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19941010
    registered := some 19941116
    fixedDate := some 19941128
    rival := .secured
    rivalDate := some 19950109
    deposit := some 20000000
    tenantBoughtOn := some 19961001 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨19941010, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C97Da28650
