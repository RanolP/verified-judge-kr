import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2011-11-24 선고 2009두20274 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-11-24_2009두20274.md` (sha256 `35e295ea6e09b4f8…`).
문장 대장: `docs/nts45/ledger/2009두20274.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2009Du20274

namespace I1

/-!
## 쟁점 2009두20274-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s11] 원문: "이러한 원심의 판단에는 경정청구기간의 기산일에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: addl_due
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소득의 귀속연도가 2001년도인 이 사건 상여처분" -/
  f1 : w.taxYear = some 2001
  /-- [s10] 원문: "원래의 종합소득 과세표준 확정신고기한인 2002. 5. 31." -/
  f2 : w.due = some 20020531
  /-- [s10] 원문: "원고가 2006. 7. 21.경 피고로부터 소득의 귀속연도가 2001년도인 이 사건 상여처분에 따른 소득금액변동통지를 받고 2006. 8. 31. 변동된 소득금액에 대한 과세표준 및 세액을 추가신고·자진납부하였다" -/
  f3 : w.addlDue = some 20060831
  /-- [s10] 원문: "2007. 8. 2. 제기되어" -/
  f4 : w.claimDate = some 20070802
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.increaseDate = none

theorem holding (w : World) (hf : Findings w) : OrdinaryTimely w := by
  have _ := hf.f1
  have _ := hf.f2
  exact ⟨20060831, 20070802, Or.inl hf.f3, hf.f4, Or.inl ⟨not_proviso_of_no_increase w hf.f5, Or.inl (by decide)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2001
    due := some 20020531
    addlDue := some 20060831
    claimDate := some 20070802 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2009Du20274
