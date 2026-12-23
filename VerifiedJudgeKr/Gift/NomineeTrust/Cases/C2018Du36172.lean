import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2018-06-28 선고 2018두36172 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-28_2018두36172.md` (sha256 `c1c840ae79d8c7b6…`).
문장 대장: `docs/gift45/ledger/2018두36172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2018Du36172

namespace I1

/-!
## 쟁점 2018두36172-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s18] 원문: "2004. 3. 31.을 증여의제일로 보아 이 사건 주식거래에 관하여 구 상증세법 제45조의2 제3항, 제1항에 따른 증여세를 과세할 수 있다고 봄이 타당하다"

**미증명** (no_facts): 명세서로 명의개서를 판정하려면(StatementCounts) 소외 회사가 주주명부를 작성하지 않았다는 사실(registerExists = some false)이 있어야 하는데, 판결문에는 그 인정 구절이 없다(s7·s8은 조문과 일반 법리이고, s19는 원심이 명의개서일을 2003년으로 볼 수 있다고 한 판단을 소개할 뿐이다). 주주명부에 명의개서가 되었다는 구절도 없어 Recorded w의 다른 경로도 닫히지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2005. 1. 14. 법률 제7335호로 개정되기 전의 것) 제45조의2 제1항, 제3항" -/
  f1 : w.lawBefore = some 7335
  /-- [s14] 원문: "소외 회사의 주식을 각기 소외 2, 소외 3, 소외 4 등의 명의로 매수하였다" -/
  f2 : w.asset = .share
  /-- [s14] 원문: "소외 회사는 2004. 3. 31. 강남세무서에 2003 사업연도 법인세 과세표준을 신고하면서 그 부속서류로서 이 사건 주식거래 등이 기재된 주식등변동상황명세서를 제출하였다" -/
  f3 : w.statementFiled = some 20040331

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고들은 2003. 12.경 비상장법인인 주식회사 석영브라이스톤(이하 ‘소외 회사’라 한다)의 주주 소외 1로부터 소외 회사의 주식을 각기 소외 2, 소외 3, 소외 4 등의 명의로 매수하였다" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ Target w ∧ w.ownerDiffers ∧ citeHas w 7010 ∧ ∃ d, w.statementFiled = some d ∧ 20040101 ≤ d := by
  refine ⟨?_, ?_, ha.a1, ?_, 20040331, hf.f3, by decide⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [citeHas, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7335
    asset := .share
    statementFiled := some 20040331
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2018Du36172
