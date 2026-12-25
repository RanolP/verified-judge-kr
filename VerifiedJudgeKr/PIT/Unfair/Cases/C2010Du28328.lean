import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2012-06-14 선고 2010두28328 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-14_2010두28328.md` (sha256 `edd18ccce00ffb1e…`).
문장 대장: `docs/pit101/ledger/2010두28328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2010Du28328

namespace I1

/-!
## 쟁점 2010두28328-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "필요한 심리를 다하지 아니함으로써"

**미증명** (court_undetermined): 건축계획 변경 사정이 양도 당시 지가에 영향을 미쳤는지 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s9] 원문: "2006. 9. 8." -/
  f2 : w.actDate = some 20060908
  /-- [s9] 원문: "이 사건 토지를 개별공시지가에 따라 산정한 양도가액 5,150,000,000원에 양도" -/
  f3 : w.deal = .sale
  /-- [s9] 원문: "5,150,000,000원" -/
  f4 : w.price = 5150000000
  /-- [s9] 원문: "그가 대표이사로 있는 주식회사 명동건설" -/
  f5 : w.taxpayerRepresents = true
  /-- [s9] 원문: "소급산정한 가액의 평균액인 7,570,827,000원" -/
  f6 : w.appraisals = [7570827000]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20060908
    deal := .sale
    price := 5150000000
    taxpayerRepresents := true
    appraisals := [7570827000] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2010Du28328
