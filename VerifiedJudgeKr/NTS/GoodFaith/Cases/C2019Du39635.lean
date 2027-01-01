import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2021-10-28 선고 2019두39635 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-10-28_2019두39635.md` (sha256 `9f755fe5c8b89bd4…`).
문장 대장: `docs/nts15/ledger/2019두39635.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2019Du39635

namespace I1

/-!
## 쟁점 2019두39635-1 — 검증용(사후 검증)

법원의 결론: 원칙 위반이다
[s36] 원문: "조세법률주의의 원칙이나 소급과세금지의 원칙 등에 비추어 위법하다"

이 판결이 스스로 세운 법리로 증명함: not_retroactive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "2016년 증여분에 대한 증여세 부과처분" -/
  f1 : w.tax = some .gift
  /-- [s33] 원문: "2016. 1. 1. 원고에 대한 이익의 증여가 있는 것으로 보아" -/
  f2 : w.eventDate = some 20160101
  /-- [s30] 원문: "2016. 2. 5.에서야 비로소 시행되었고" -/
  f3 : w.effectiveFrom = some 20160205
  /-- [s36] 원문: "과세를 위한 일부 요건을 시행령에 위임한" -/
  f4 : w.ruleKind = .substantive

theorem holding (w : World) (hf : Findings w) : RetroBreach w := by
  exact ⟨hf.f4, 20160101, 20160205, by simp [completion, Tax.kind, hf.f1, hf.f2], hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .gift
    eventDate := some 20160101
    effectiveFrom := some 20160205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2019Du39635
