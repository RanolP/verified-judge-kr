import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2013-10-11 선고 2013두10519 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-11_2013두10519.md` (sha256 `44da7f9ebc2af912…`).
원심: 서울고등법원 2013-05-09 선고 2012누9033, precedent-kr `세무/하급심/서울고등법원_2013-05-09_2012누9033.md` (sha256 `b9365d404cbf9298…`).
제1심: 서울행정법원 2012-02-15 선고 2011구단19263, precedent-kr `세무/하급심/서울행정법원_2012-02-15_2011구단19263.md` (sha256 `59b4f02578f25102…`).
문장 대장: `docs/nts26/ledger/2013두10519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du10519

namespace I1

/-!
## 쟁점 2013두10519-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s25] 원문: "그 양도소득세의 부과제척기간을 10년으로 보아야 한다는 이유로 원고의 주장을 배척한 조치는 그 결론에 있어서 정당하고"

**미증명** (no_facts): 원심·제1심(a40·b12)에서 처분일 2010. 12. 1., 기한 내 무신고, 기산일 2003. 6. 1.은 가져왔다. 그러나 10년 기간의 요건인 포탈(evaded)을 따로 말한 구절이 대법원·원심·제1심에 없다("부정한 행위에 해당하여 10년"이라고만 한다). 무신고 7년으로는 기간이 2010. 5. 31.에 끝나 법원의 결론(기간 안)이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "그 양도소득세의 부과제척기간" -/
  f1 : w.tax = .income
  /-- [s15] 원문: "이 사건 처분의 양도소득세 본세에 관한 부분" -/
  f2 : w.levy = .principal
  /-- [s14] 원문: "원고 명의의 소유권이전등기를 하지 아니한 채 곧바로 소외 3에게 소유권이전등기를 마쳐 주었으므로" -/
  f3 : w.liable = .taxpayer
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.startShift = none
  /-- [제1심 서울행정법원 2012-02-15 선고 2011구단19263 · b12] 원문: "2010. 12. 1. 원고에게 2002년 귀속 양도소득세 1,612,653,000원을 부과, 고지하는 이 사건 처분"
  상급심에서 파기·배척되지 않음: 상고심의 다툼은 양도 대상과 부정행위이고 처분일은 다투어지지 않았다. -/
  f6 : w.assessed = 20101201
  /-- [원심 서울고등법원 2013-05-09 선고 2012누9033 · a40] 원문: "원고가 2003. 5. 31.까지 양도소득과세표준을 신고하지 아니한 사실"
  상급심이 수긍함: [s25] "원고의 주장을 배척한 조치는 그 결론에 있어서 정당하고" -/
  f7 : w.filedInTime = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "원고의 행위가 ‘사기 기타 부정한 행위’에 해당하여" -/
  a1 : w.fraudAct
  /-- [원심 서울고등법원 2013-05-09 선고 2012누9033 · a40] 원문: "이를 부과할 수 있는 날인 2003. 6. 1."
  상급심이 수긍함: [s25] "원고의 주장을 배척한 조치는 그 결론에 있어서 정당하고" -/
  a2 : StartsOn w 20030601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fraudAct := True
    assessed := 20101201
    filedInTime := false
    filingDue := 20030531 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨trivial, startsOn_filing model 20030531 20030601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl ⟨fun _ => ⟨rfl, rfl⟩, fun _ => rfl⟩ rfl (by decide)⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du10519
