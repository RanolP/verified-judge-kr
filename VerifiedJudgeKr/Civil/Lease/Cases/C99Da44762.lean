import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1999-12-07 선고 99다44762 (건물명도·임대차보증금)

원문: precedent-kr `민사/대법원/대법원_1999-12-07_99다44762_44779.md` (sha256 `70a2f648df23e359…`).
문장 대장: `docs/lease3/ledger/99다44762.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da44762

namespace I1

/-!
## 쟁점 99다44762-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s8] 원문: "그 무렵 피고(반소원고) 2는 주택임대차보호법 제3조 제1항에 의하여 대항력을 취득하였다고 할 것이고"

**미증명** (no_facts): OppRequisites w에는 인도일(delivered)과 주거용 건물(Housing)이 필요하다. 판결문에는 임차와 전입신고(1995. 8. 23.)만 있고 임차인이 주택을 인도받은(입주한) 날을 말하는 구절이 없다. 또 임차 목적물이 든 건물이 '근린생활시설 및 다가구주택'으로 적혀 있는데 그것이 주거용 건물이라는 판단 구절(residentialUse)도 따로 없다. 법원이 '그 무렵 대항력을 취득하였다'고 한 것은 결론이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고(반소원고) 2는 1995. 8. 20. ○○빌라□동(호수 생략)을 임차보증금 2,500만 원에 임차하고" -/
  f1 : w.leased = true
  /-- [s7] 원문: "지하 1층, 지상 3층의 근린생활시설 및 다가구주택(○○빌라□동)" -/
  f2 : w.premises = .mixed
  /-- [s7] 원문: "임차보증금 2,500만 원에 임차하고" -/
  f3 : w.deposit = some 25000000
  /-- [s7] 원문: "1995. 8. 23. 전입 주소를 경기 화성군 (주소 1 생략)○○빌라□동(호수 생략)으로 하여 전입신고를 마친 사실" -/
  f4 : w.registered = some 19950823
  /-- [s7] 원문: "원고가 위 ○○빌라□동 건물을 낙찰 받고 대금을 지급하여 소유권을 취득한 사실" -/
  f5 : w.rival = .auctionBuyer
  /-- [s7] 원문: "1995. 10. 6. 제1번 근저당권, 1996. 2. 2. 제2번 근저당권이 각 설정된 사실, 근저당권의 실행으로 임의경매절차가 진행되어" -/
  f6 : w.seniorDate = some 19951006

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "전입신고를 할 당시를 기준으로 하여 보면 비록 건축물관리대장 및 등기부가 작성되기 이전이지만 그 전입신고 내용이 실제 건물의 소재지 지번과 정확히 일치하여 일반 사회통념상 그 주민등록으로 당해 임대차 건물에 임차인이 주소 또는 거소를 가진 자로 등록되어 있다는 것을 충분히 인식할 수 있었으므로" -/
  a1 : w.regPublic 19950823

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : refDate w = some 19951006 ∧ (∃ y : Nat, w.registered = some y ∧ y < 19951006) ∧ ¬ NoNoticeBefore w 19951006 := by
  exact ⟨by simp [refDate, hf.f5, hf.f6], ⟨19950823, hf.f4, by decide⟩, fun h => h 19950823 (by decide) ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    premises := .mixed
    deposit := some 25000000
    registered := some 19950823
    rival := .auctionBuyer
    seniorDate := some 19951006 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Da44762
