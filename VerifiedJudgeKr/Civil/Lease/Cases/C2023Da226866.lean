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

이 판결이 스스로 세운 법리로 증명함: employee_not_director
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2019. 12. 4. 피고와 이 사건 부동산에 관하여 임대차보증금 2억 원, 차임 월 1,500만 원, 임대차기간 2019. 12. 12.부터 2021. 12. 11.까지로 하는 임대차계약을 체결하였다" -/
  f1 : w.leased = true
  /-- [s10] 원문: "임대차보증금 2억 원" -/
  f2 : w.deposit = some 200000000
  /-- [s34] 원문: "이 사건 주택을 인도받아 주민등록을 마친 소외인" -/
  f3 : w.premises = .dwelling
  /-- [s14] 원문: "피고는 2019. 11. 6. 설립된 회사로서" -/
  f4 : w.corp = some .company
  /-- [s34] 원문: "피고로부터 이 사건 주택을 인도받아 주민등록을 마친 소외인은 피고의 대표이사 겸 사내이사의 지위에 있었으므로" -/
  f5 : w.occRole = some .director
  /-- [s11] 원문: "소외인은 2019. 12. 12. 이 사건 부동산을 인도받아" -/
  f6 : w.occDelivered = some 20191212
  /-- [s11] 원문: "2020. 2. 18. 전입신고를 마친 다음" -/
  f7 : w.occRegistered = some 20200218

theorem holding (w : World) (hf : Findings w) : OppBarred w ∧ PriBarred w := by
  have hb : CorpBar w := by
    refine ⟨⟨.company, hf.f4⟩, ?_⟩
    intro ⟨_, h⟩
    rcases h with ⟨hk, _⟩ | ⟨_, hr⟩
    · rw [hf.f4] at hk; cases hk
    · rw [hf.f5] at hr; cases hr
  exact ⟨Or.inr (Or.inl hb), Or.inr (Or.inl hb)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 200000000
    corp := some .company
    occRole := some .director
    occDelivered := some 20191212
    occRegistered := some 20200218 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2023Da226866
