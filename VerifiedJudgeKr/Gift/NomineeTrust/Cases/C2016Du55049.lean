import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-05-17 선고 2016두55049 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-05-17_2016두55049.md` (sha256 `7fbf80ab4c4e06e0…`).
문장 대장: `docs/gift45/ledger/2016두55049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2016Du55049

namespace I1

/-!
## 쟁점 2016두55049-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s31] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 쟁점은 명의자 앞으로 주주명부에 명의개서가 되었는지(주주명부가 존재했는지)다. 법원은 주주명부가 존재하는데도 제출을 거부하는 것은 아닌지 의심이 든다고만 하고(s28) 심리 미진으로 파기환송했다(s30, s31). 주주명부의 작성 여부(registerExists)와 명의개서(record)를 인정한 구절이 없어 Recorded w도 그 부정도 끌어낼 수 없다. 주위적 처분사유(명세서로 명의개서 판정)는 판단이 생략되었다(s34).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s16] 원문: "소외 5 회사의 주권미발행 주식을" -/
  f2 : w.asset = .share
  /-- [s9] 원문: "소외 5 회사는 2004. 3. 30. 강남세무서에 2003 사업연도 법인세 과세표준을 신고하면서 그 부속서류로서 이 사건 주식거래 등이 기재된 주식등변동상황명세서를 제출하였다" -/
  f3 : w.statementFiled = some 20040330
  /-- [s16] 원문: "원고 3은 소외 4의 명의로 2억 6,810만 원에 7,660주를 각 매수하였다" -/
  f4 : w.acquiredHow = .purchase

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "소외 5 회사의 주식을 각기 소외 2, 소외 3, 소외 4 등의 명의로 매수하였다" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ Target w ∧ w.ownerDiffers := by
  have _ := hf.f3
  have _ := hf.f4
  refine ⟨?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    asset := .share
    statementFiled := some 20040330
    acquiredHow := .purchase
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2016Du55049
