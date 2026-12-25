import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2026-10-30 선고 2026두31230 (종합소득세경정청구거부처분취소청구)

원문: precedent-kr `세무/대법원/대법원_2026-10-30_2026두31230.md` (sha256 `8a4585114aa6f701…`).
문장 대장: `docs/pit17/ledger/2026두31230.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2026Du31230

namespace I1

/-!
## 쟁점 2026두31230-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s39] 원문: "이러한 원심의 판단에 상고이유 주장과 같이"

이 판결이 스스로 세운 법리로 증명함: split_cost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "분할합병등기일을 2021. 7. 1.로 하기로 하는 분할합병계약" -/
  f1 : w.event = some .division
  /-- [s11] 원문: "총 3,347,413,766원에 매수" -/
  f2 : w.purchaseTotal = some 3347413766
  /-- [s13] 원문: "자기자본비율’이라 한다)이 0.60878이라고 통지" -/
  f3 : w.equityRatio = some 60878
  /-- [s14] 원문: "2,037,838,552원을" -/
  f4 : w.costUsed = some 2037838552

theorem holding (w : World) (hf : Findings w) : CostUpheld w := by
  exact ⟨hf.f1, _, _, _, hf.f2, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := some .division
    purchaseTotal := some 3347413766
    equityRatio := some 60878
    costUsed := some 2037838552 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2026Du31230
