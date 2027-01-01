import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2012-05-09 선고 2010두13234 (제2차납세의무지정처분취소등)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2010두13234.md` (sha256 `577a7b457c774035…`).
문장 대장: `docs/nts26/ledger/2010두13234.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2010Du13234

namespace I1

/-!
## 쟁점 2010두13234-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s11] 원문: "원심의 이와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: secondary_after_due, secondary_liability, withdrawn_levy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "세광주택의 과점주주인 원고에게 세광주택의 제2차 납세의무자로 지정하는 통지를 하면서" -/
  f1 : w.liable = .secondary
  /-- [s10] 원문: "2008. 5. 28. 세광주택의 과점주주인 원고에게" -/
  f2 : w.assessed = 20080528
  /-- [s10] 원문: "2003. 1. 16. 세광주택 주식회사(이하 ‘세광주택’이라 한다)에 2001 사업연도 법인세(계산서미교부가산세) 6,500만 원을 납부기한 2003. 1. 31.로 정하여 부과하였다가(이하 ‘당초 부과처분’이라 한다), 그 납세고지서에 세액산출근거 등이 부정확하게 기재된 하자가 있어 당초 부과처분에 대한 취소소송이 계속 중이던 2005. 5. 18. 세광주택에게 세액산출근거 등을 별도로 기재한 납세고지서에 의하여 위 법인세 6,500만 원을 납부기한 2005. 5. 31.로 정하여 부과함(이하 ‘새로운 부과처분’이라 한다)과 아울러 2005. 5. 20. 당초 부과처분을 직권으로 취소한 사실" -/
  f3 : w.mains = [⟨20030116, 20030131, true⟩, ⟨20050518, 20050531, false⟩]

theorem holding (w : World) (hf : Findings w) : Within w := by
  have hst : standing w = some ⟨20050518, 20050531, false⟩ := by simp [standing, hf.f3]
  refine ⟨_, 5, .secondary _ hf.f1 hst, .secondary hf.f1, ?_⟩
  rw [hf.f2]
  exact Nat.lt_trans (by decide : 20080528 < 20050531 + 50000)
    (Nat.add_lt_add_right (secondaryFrom_after w ⟨20050518, 20050531, false⟩).2 _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    liable := .secondary
    assessed := 20080528
    mains := [⟨20030116, 20030131, true⟩, ⟨20050518, 20050531, false⟩] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2010Du13234
