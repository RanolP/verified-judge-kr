import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2017-09-21 선고 2016두60201 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-21_2016두60201.md` (sha256 `b042782eb5712adf…`).
문장 대장: `docs/nts45/ledger/2016두60201.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2016Du60201

namespace I1

/-!
## 쟁점 2016두60201-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s34] 원문: "이러한 원심의 판단에는 이 사건 조항의 적용시기 및 법인세에서 후발적 경정청구가 제한되는 특별한 사정 등에 관한 법리를 오해함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): 법원은 분양계약 해제가 후발적 사유가 될 수 없다고 본 원심을 파기했을 뿐(개정 시행령 제69조 제3항은 2009 사업연도분에 적용되지 않고, 해제일 사업연도에 차감하는 기업회계 기준·관행도 없다), 사유 해당의 나머지 요건은 판단하지 않고 환송했다. Ground w에 필요한 구절이 없다: (1) 해제가 해제권 행사에 따른 것인지 그 밖의 방법인지(s16은 '잔금 미지급 등으로 인하여 … 해제되었다'고만 한다), (2) 2009 사업연도 법인세의 법정신고기한과 해제일(AfterDue: 판결문에는 '2012 사업연도', '2013 사업연도'만 있다), (3) 해제된 계약이 계산 근거가 된 거래의 효력과 관계된다는 판단 구절(aboutBasis). 특별한 사정의 부정(¬ w.laterYearOffset)도 한 구절로 받지 못했다: s32는 규정 쪽만, s33은 기업회계 기준·관행 쪽만 말하는데 laterYearOffset은 둘을 한 술어로 묶고 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고에게 2009 사업연도의 법인세에 대한 환급을 구하는 경정청구를 하였으나" -/
  f1 : w.levy = .corporate
  /-- [s17] 원문: "2009 사업연도의 법인세에 대한 환급을 구하는 경정청구" -/
  f2 : w.taxYear = some 2009
  /-- [s17] 원문: "2013. 3. 29. 분양계약의 해제로 감소된 분양률을 기준으로 2008 사업연도 내지 2010 사업연도의 법인세를 재산정한 다음, 피고에게 2009 사업연도의 법인세에 대한 환급을 구하는 경정청구를 하였으나" -/
  f3 : w.claimDate = some 20130329

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .corporate
    taxYear := some 2009
    claimDate := some 20130329 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2016Du60201
