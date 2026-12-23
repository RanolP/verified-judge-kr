import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2017-09-12 선고 2017두38119 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-12_2017두38119.md` (sha256 `402be3b5022d3ee4…`).
문장 대장: `docs/nts45/ledger/2017두38119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2017Du38119

namespace I1

/-!
## 쟁점 2017두38119-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s28] 원문: "원심이 이 사건 조항에 의해 원고의 후발적 경정청구가 제한될 수 없다고 본 것은 정당하고"

**미증명** (no_facts): 법원이 판단한 것은 해제가 후발적 사유에서 제외되는 특별한 사정이 없다는 점뿐이다. Ground w에 필요한 나머지 구절이 없다: (1) 법정신고기한과 해제일(AfterDue: 판결문에는 '2013. 12.부터 2014년까지'만 있고 법정신고기한은 없다), (2) 해제된 분양계약이 계산 근거가 된 거래의 효력과 관계된다는 이 사건에 관한 판단 구절(aboutBasis). 특별한 사정이 없어 GroundBarred가 아니라는 점과, 나머지 두 요건이 있으면 사유에 해당한다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "2008 내지 2010 사업연도 법인세에 관한 경정청구를 하였으나" -/
  f1 : w.levy = .corporate
  /-- [s24] 원문: "드림리츠를 대위하여 전체 분양세대 중 잔금을 미납하고 있던 1,281세대에 대한 분양계약을 해제하였다" -/
  f2 : w.event = .rescissionByRight
  /-- [s25] 원문: "드림리츠는 2014. 2. 3. 피고에게" -/
  f3 : w.claimDate = some 20140203

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "원고의 후발적 경정청구가 제한되는 특별한 사정을 인정할 수도 없다고 판단하였다" -/
  a1 : ¬ w.laterYearOffset

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ GroundBarred w ∧ (w.aboutBasis → AfterDue w → Ground w) := by
  have _ := hf.f1
  refine ⟨fun g => ha.a1 g.2, fun h1 h2 => ?_⟩
  simp only [Ground, hf.f2]
  exact ⟨h1, h2, fun g => ha.a1 g.2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .corporate
    event := .rescissionByRight
    claimDate := some 20140203 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2017Du38119
