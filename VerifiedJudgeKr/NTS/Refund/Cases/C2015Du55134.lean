import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2017-07-11 선고 2015두55134 (경정거부처분취소·법인세원천징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2015두55134_55141.md` (sha256 `e9a5359f861d6bd0…`).
문장 대장: `docs/nts45/ledger/2015두55134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2015Du55134

namespace I1

/-!
## 쟁점 2015두55134-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s51] 원문: "지급명세서상 소득자로 기재된 원고 에스씨에이가 도관회사라고 하더라도 구 국세기본법 제45조의2 제4항에 정한 원천징수대상자로서 경정청구권을 행사할 수 있다고 보아"

**미증명** (no_facts): 제4항 청구권자(WhFiler) 요건 가운데 판결문에 구절이 없는 것이 있다. (1) 지급명세서를 제출기한까지 제출했다는 사실: '지급명세서상 소득자로 기재된'(s51)만 있고 기한 내 제출 구절이 없다. (2) 원천징수된 소득이 제4항이 열거한 소득이라는 판단(whListed): s48은 법령 문장이고 이 사건 소득이 어느 호에 해당한다는 판단 구절이 없다. (3) 과세연도 표기(taxYear): 청구 대상분의 '○○ 사업연도' 표기가 없다(2010 사업연도는 직권취소된 부분에 관한 것이다). 또 이 쟁점의 법리(지급명세서·원천징수영수증에 기재된 소득자는 형식적 귀속자라도 원천징수대상자다, s50)는 규칙에 없어 claimant = .withholdee를 법원의 판단(a1)으로 받을 수밖에 없다. 청구인이 원천징수대상자이고 원천징수세액이 납부되었다는 두 요건만 부분으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 양도소득의 10%에 해당하는 391,560,779,680원을 원천징수하여 납부하고" -/
  f1 : w.whPaid = true
  /-- [s23] 원문: "원고 에스씨에이는 2012. 5. 9. 피고에게" -/
  f2 : w.claimDate = some 20120509

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s51] 원문: "지급명세서상 소득자로 기재된 원고 에스씨에이가 도관회사라고 하더라도 구 국세기본법 제45조의2 제4항에 정한 원천징수대상자로서" -/
  a1 : w.claimant = .withholdee

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.claimant = .withholdingAgent ∨ w.claimant = .withholdee) ∧ w.whPaid = true := by
  exact ⟨Or.inr ha.a1, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimant := .withholdee
    whPaid := true
    claimDate := some 20120509 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2015Du55134
