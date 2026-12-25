import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2026-01-08 선고 2022두35091 (법인(원천)세경정거부처분 취소청구)

원문: precedent-kr `세무/대법원/대법원_2026-01-08_2022두35091.md` (sha256 `03fac2f53ac040de…`).
문장 대장: `docs/cit93/ledger/2022두35091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2022Du35091

namespace I1

/-!
## 쟁점 2022두35091-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s38] 원문: "원심판결을 파기하고, 사건을 다시 심리ㆍ판단하도록"

**미증명** (court_undetermined): 국내 미등록 특허기술이 국내에서 사실상 사용되었는지를 심리하라며 파기환송했다. 사용 여부 사실이 정해지지 않았다. 캐나다법인 몫에 한·캐 조약을 적용할지는 배척했지만(s14-16) 처분 적법 여부는 남는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 사용료’라 한다)를 지급하고" -/
  f1 : w.asserted = .royalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2022Du35091
