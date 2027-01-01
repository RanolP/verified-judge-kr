import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2011-11-24 선고 2009두23587 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-11-24_2009두23587.md` (sha256 `f381c49afdf3b09a…`).
문장 대장: `docs/nts45/ledger/2009두23587.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2009Du23587

namespace I1

/-!
## 쟁점 2009두23587-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s11] 원문: "이러한 원심의 판단에는 경정청구기간의 기산일에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: addl_due_wh
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "당초의 연말정산세액의 납부기한인 2004. 2. 10." -/
  f1 : w.due = some 20040210
  /-- [s11] 원문: "당초의 연말정산세액의 납부기한(근로소득이 귀속되는 당해 연도의 다음 연도 2월 10일) 다음날부터 기산된다는 전제 아래, 비록 피고가 2006. 3. 16.경 ‘이 사건 외주운송비가 2003 사업연도에 사외로 유출되었으나 그 귀속이 불분명하다’는 이유로 이 사건 외주운송비 상당액을 대표자에 대한 상여로 처분한 다음 원고에게 그 소득금액변동통지를 하였고, 원고가 납부기한 내인 2006. 4. 10. 피고에게 그에 따른 소득세를 원천징수하여 납부하고 그 지급조서를 제출하였다고 하더라도, 위 원천징수세액의 경정을 구하는 이 사건 경정청구는 구 소득세법 제128조 제1항 본문, 제137조 제1항에서 정한 당초의 연말정산세액의 납부기한인 2004. 2. 10." -/
  f2 : w.taxYear = some 2003
  /-- [s11] 원문: "원고가 납부기한 내인 2006. 4. 10. 피고에게 그에 따른 소득세를 원천징수하여 납부하고" -/
  f3 : ∃ d, w.addlDue = some d ∧ 20060410 ≤ d
  /-- [s11] 원문: "2007. 4. 20. 제기되어" -/
  f4 : w.claimDate = some 20070420
  /-- [s11] 원문: "원고가 납부기한 내인 2006. 4. 10. 피고에게 그에 따른 소득세를 원천징수하여 납부하고" -/
  f5 : w.claimant = .withholdingAgent
  /-- [s11] 원문: "원고가 납부기한 내인 2006. 4. 10. 피고에게 그에 따른 소득세를 원천징수하여 납부하고" -/
  f6 : w.whPaid = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.increaseDate = none

theorem holding (w : World) (hf : Findings w) : OrdinaryTimely w := by
  have _ := hf.f1
  obtain ⟨d, hd, hl⟩ := hf.f3
  refine ⟨d, 20070420, Or.inl hd, hf.f4, Or.inl ⟨not_proviso_of_no_increase w hf.f7, Or.inr ⟨Or.inr ⟨2003, hf.f2, by decide⟩, ?_⟩⟩⟩
  have h2 : 20050713 ≤ addYears d 2 := Nat.le_trans (by decide) (Nat.add_le_add_right hl _)
  simp only [limit2000, if_pos h2]
  split
  · exact Nat.le_trans (by decide) (Nat.add_le_add_right hl _)
  · exact Nat.le_trans (by decide) (Nat.add_le_add_right hl _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    due := some 20040210
    taxYear := some 2003
    addlDue := some 20060410
    claimDate := some 20070420
    claimant := .withholdingAgent
    whPaid := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2009Du23587
