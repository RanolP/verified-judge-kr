import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2012-03-29 선고 2011두4855 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-03-29_2011두4855.md` (sha256 `c598a3b1eebe95b6…`).
문장 대장: `docs/nts22/ledger/2011두4855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2011Du4855

namespace I1

/-!
## 쟁점 2011두4855-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s15] 원문: "2002 사업연도 법인세 부과처분의 취소를 구하는 부분의 소를 각하한 원심의 결론은 결국 정당하고"

이 판결이 스스로 세운 법리로 증명함: closed_original
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 2002 사업연도 법인세 2,649,499,491원, 2003 사업연도 법인세 3,981,470,934원, 2004 사업연도 법인세 34,402,958,929원을 각 신고·납부" -/
  f1 : w.originalForm = some .taxReturn
  /-- [s14] 원문: "그 법정신고기한인 2003. 3. 31." -/
  f2 : w.filingDeadline = some 20030331
  /-- [s14] 원문: "2006. 12. 5. 이 사건 증액경정처분" -/
  f3 : w.increaseOn = some 20061205
  /-- [s10] 원문: "2002 사업연도 법인세 4,019,324,090원, 2003 사업연도 법인세 357,344,570원, 2004 사업연도 법인세 83,562,320원을 각 증액경정" -/
  f4 : w.increaseAmount = some 4019324090
  /-- [s10] 원문: "이 사건 각 증액경정처분 중 2002 사업연도 법인세 4,019,324,090원, 2003 사업연도 법인세 357,344,570원, 2004사업연도 법인세 83,562,320원을 각 감액경정한 사실" -/
  f5 : w.reductionAmount = some 4019324090

theorem holding (w : World) (hf : Findings w) : NothingLeftToCancel w := by
  exact ⟨OriginalClosed.returned 20030331 20061205 hf.f1 hf.f2 (by decide) hf.f3 (by decide),
    4019324090, hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    originalForm := some .taxReturn
    filingDeadline := some 20030331
    increaseOn := some 20061205
    increaseAmount := some 4019324090
    reductionAmount := some 4019324090 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두4855-2 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s17] 원문: "당초 신고한 세액에 대해서도 취소를 구할 수 있다고 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: closed_original
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2004 사업연도 법인세 34,402,958,929원을 각 신고·납부" -/
  f1 : w.originalForm = some .taxReturn
  /-- [s17] 원문: "그 법정신고기한인 2005. 3. 31." -/
  f2 : w.filingDeadline = some 20050331
  /-- [s17] 원문: "2006. 12. 5. 이 사건 증액경정처분" -/
  f3 : w.increaseOn = some 20061205

theorem holding (w : World) (hf : Findings w) : OriginalCancellable w := by
  exact .claim (.byDeadline 20050331 20061205 hf.f1 hf.f2 (by decide) hf.f3 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    originalForm := some .taxReturn
    filingDeadline := some 20050331
    increaseOn := some 20061205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2011Du4855
