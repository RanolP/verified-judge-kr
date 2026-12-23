import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2003-02-11 선고 2002도5679 (특정경제범죄가중처벌등에관한법률위반(배임)(피고인1·2·3·4에대하여일부인정된죄명:업무상배임)·사기·상호신용금고법위반·상호저축은행법위반·무고·선원법위반)

원문: precedent-kr `형사/대법원/대법원_2003-02-11_2002도5679.md` (sha256 `b73350cb25a6b110…`).
문장 대장: `docs/wage36/ledger/2002도5679.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2002Do5679

namespace I1

/-!
## 쟁점 2002도5679-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "과연 위 피고인이 지급기일 안에 퇴직금을 지급할 수 없었던 불가피한 사정이 있었는지 여부를 살펴보았어야 할 것임에도 이를 게을리 한 채"

**미증명** (court_undetermined): 대법원은 불가피한 사정(책임조각사유)이 있었는지를 원심이 더 심리했어야 한다며 파기환송했고, 그 사유가 있는지 결론을 내지 않았다. '모든 노력과 성의를 다한 흔적이 엿보일' 뿐이라는 구절은 노력을 다했다는 판단이 아니어서 bestEfforts로 옮기지 않았다. 2001. 6. 5. 재산보전처분으로 법원 허가 없이는 채무를 변제할 수 없게 되었다는 사실은 World에 옮길 필드가 없다(authLost는 해임·사임·정리절차 개시결정·파산선고로 지급권한을 잃은 날이고, 법원도 이 사정을 지급권한 상실이 아니라 불가피한 사정의 심리 대상으로 들었다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "선원법 제5조, 근로기준법 제36조" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2002Do5679
