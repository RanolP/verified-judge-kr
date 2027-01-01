import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1990-05-22 선고 89다카18648 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1990-05-22_89다카18648.md` (sha256 `a3b96b95326066ac…`).
문장 대장: `docs/lease3/ledger/89다카18648.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C89DaKa18648

namespace I1

/-!
## 쟁점 89다카18648-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "그와 같은 사정만으로는 원고들과 피고 사이에 이 사건 건물에 관한 임대차의 효력이 생겼다고 볼 수는 없는 것이다"

이 판결이 스스로 세운 법리로 증명함: knowledge_not_bad_faith
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 1984.10.8. 소외회사로부터 신축중인 이 사건 건물을 임차하고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 건물에 관하여 원고들 앞으로 1987.12.14.자 경락을 원인으로 한 소유권이전등기가 마쳐진 사실" -/
  f2 : w.rival = .auctionBuyer
  /-- [s8] 원문: "1984.10.8. 소외회사로부터 신축중인 이 사건 건물을 임차하고 같은 달 25. 입주하여 같은 해 11.1.대구 수성구 (주소 생략) 아파트 ○호로 주민등록의 전입신고를 하였는데, 소외회사는 같은 해 12.14.(11.14.은 오기로 보인다) 위 건물의 표시를 같은 번지의 아파트 △호로 하여 소유권보존등기절차를 마침과 동시에 원고들 앞으로 근저당설정등기절차를 마쳐준 사실" -/
  f3 : w.seniorDate = some 19841214
  /-- [s8] 원문: "피고는 1984.10.8. 소외회사로부터 신축중인 이 사건 건물을 임차하고 같은 달 25. 입주하여" -/
  f4 : w.delivered = some 19841025
  /-- [s8] 원문: "1984.10.8. 소외회사로부터 신축중인 이 사건 건물을 임차하고 같은 달 25. 입주하여 같은 해 11.1.대구 수성구 (주소 생략) 아파트 ○호로 주민등록의 전입신고를 하였는데" -/
  f5 : w.registered = some 19841101
  /-- [s8] 원문: "아파트 △호인 이 사건 건물에 임차인이 주소를 가진 자로 등록되었다고" -/
  f6 : w.premises = .dwelling
  /-- [s8] 원문: "소외회사는 같은 해 12.14.(11.14.은 오기로 보인다) 위 건물의 표시를 같은 번지의 아파트 △호로 하여 소유권보존등기절차를 마침과 동시에" -/
  f7 : w.relabeledOn = some 19841214
  /-- [s8] 원문: "원고들이 1987.9.4. 이 사건 건물에 관한 경매신청을 함으로써 같은 달 11. 대구지방법원으로부터 경매개시결정이 내려지자 같은 해 10.5. 그 신고에 의하여 주민등록표상의 주소란을 대구 수성구 (주소 생략) 아파트 ○호에서 같은 번지의 아파트 △호로 등록사항이 정정되도록 하였는데" -/
  f8 : w.relabelFixedOn = some 19871005
  /-- [s10] 원문: "소론과 같이 원고들이 당초 피고의 임차사실을 알면서 근저당권을 취득하였고 또한 경매절차진행 중에 그 부동산임대차 조사보고서를 통하여 피고가 이 사건 건물에 관한 주민등록을 정정하고 있음을 알고 있었다 하더라도" -/
  f9 : w.denialPlea = some .knewLease

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "일반사회통념상 위 아파트 ○호로된 주민등록으로 아파트 △호인 이 사건 건물에 임차인이 주소를 가진 자로 등록되었다고 제3자가 인식할 수도 없는 것이므로" -/
  a1 : ¬ w.labelStillClear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OppBarred w ∧ PleaFails w := by
  exact ⟨Or.inr (Or.inr (Or.inr (Or.inr ⟨19841214, by simp [refDate, hf.f2, hf.f3], Or.inr (Or.inr (Or.inl ⟨⟨19841101, 19841214, 19871005, hf.f5, hf.f7, hf.f8, by decide, by decide, by decide⟩, Or.inl ha.a1⟩))⟩))), hf.f9⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    seniorDate := some 19841214
    delivered := some 19841025
    registered := some 19841101
    relabeledOn := some 19841214
    relabelFixedOn := some 19871005
    denialPlea := some .knewLease }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C89DaKa18648
