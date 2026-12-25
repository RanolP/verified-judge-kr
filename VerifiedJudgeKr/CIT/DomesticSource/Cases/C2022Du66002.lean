import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2026-04-09 선고 2022두66002 (경정거부처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2026-04-09_2022두66002.md` (sha256 `70d2f19033702e57…`).
문장 대장: `docs/cit93/ledger/2022두66002.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2022Du66002

namespace I1

/-!
## 쟁점 2022두66002-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s60] 원문: "원심판결을 파기하고, 사건을 다시 심리ㆍ판단하도록"

**미증명** (court_undetermined): 자본적 자산이 아니어서 제16조 면제는 안 된다고 했지만, 한·미 협약 제6조 제7항의 원천(매각 장소)을 심리하라며 파기환송했다. 매각 장소 사실이 정해지지 않았고 규칙에도 제6조 제7항이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "이 사건 소득이 이 사건 특허 등의 매각대가로 수취한 확정적인 고정대가" -/
  f1 : w.asserted = .intangibleSale
  /-- [s11] 원문: "한미조세협약" -/
  f2 : w.claimed = some .us
  /-- [s9] 원문: "특허 7개 및 출원 중 발명 7개" -/
  f3 : w.trademarkSold = false
  /-- [s45] 원문: "원고가 사업에 사용하는 재산" -/
  f4 : w.usedInBusiness = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Relief .us w := by
  intro hr
  simp [Relief, CapitalAssetUS, hf.f1, hf.f3, hf.f4] at hr

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .intangibleSale
    claimed := some .us
    trademarkSold := false
    usedInBusiness := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2022Du66002
