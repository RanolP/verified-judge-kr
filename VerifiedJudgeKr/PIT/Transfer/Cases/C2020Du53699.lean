import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2021-04-08 선고 2020두53699 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-04-08_2020두53699.md` (sha256 `606c0f1fe0293e07…`).
문장 대장: `docs/pit88/ledger/2020두53699.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2020Du53699

namespace I1

/-!
## 쟁점 2020두53699-1 — 검증용(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s26] 원문: "법리 등을 오해하여 판결 결과에 영향을 미친 잘못"

**미증명** (rule_gap): 다툼은 채무자 파산으로 구상권을 행사할 수 없게 된 것이 후발적 경정청구 사유인지였다(s13, s14, s22). 규칙에 경정청구가 없다. 경매가 양도 요건을 갖춘다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s19] 원문: "근저당권을 실행하기 위한 경매절차에서 매각" -/
  f2 : w.form = some .auction
  /-- [s17] 원문: "이 사건 토지에 관하여 채권최고액 20억 8,000만 원" -/
  f3 : w.taxpayerOwned = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InScope w ∧ Onerous w := by
  simp [InScope, Onerous, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .auction
    taxpayerOwned := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2020Du53699
