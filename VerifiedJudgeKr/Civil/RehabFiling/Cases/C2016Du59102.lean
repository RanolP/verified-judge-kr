import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2018-06-12 선고 2016두59102 (과징금납부명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-06-12_2016두59102.md` (sha256 `f83909720d1024da…`).
원심: 서울고등법원 2016-10-20 선고 2016누47705, precedent-kr `일반행정/하급심/서울고등법원_2016-10-20_2016누47705.md` (sha256 `65fd2e8432af4d6b…`).
문장 대장: `docs/rehab152/ledger/2016두59102.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2016Du59102

namespace I1

/-!
## 쟁점 2016두59102-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s14] 원문: "이 사건 공동행위 중 원고에 대한 회생절차개시결정 전까지 부분에 대한 피고의 과징금 청구권은 채무자회생법 제118조 제1호에 따른 회생채권임에도"

이 판결이 스스로 세운 법리로 증명함: cartel_part
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 공동행위 중 원고에 대한 회생절차개시결정 전까지 부분에 대한 피고의 과징금 청구권" -/
  f1 : w.cause = some .cartelPart
  /-- [원심 서울고등법원 2016-10-20 선고 2016누47705 · a15] 원문: "광주지방법원은 원고에 대하여 2009. 7. 16. 회생절차개시결정을 한 뒤"
  상급심에서 파기·배척되지 않음: 원심의 다툼 없는 사실이다(a45). 상고이유는 회생채권과 면책의 법리만 다투었다(s16). -/
  f2 : w.commence = some 20090716
  /-- [원심 서울고등법원 2016-10-20 선고 2016누47705 · a37] 원문: "원고 등 12개사는 2007. 5.경부터 2011. 7.경까지 사장단·임원급·실무진 모임 등을 통하여 총 6차례에 걸쳐 이면지·골심지 표준가격을"
  상급심에서 파기·배척되지 않음: 원심의 다툼 없는 사실이다(a45). 상고이유는 회생채권과 면책의 법리만 다투었다(s16). -/
  f3 : ∃ d, w.causeOn = some d ∧ d ≤ 20070531

theorem holding (w : World) (hf : Findings w) : Rehab118 w := by
  obtain ⟨d, hd, hle⟩ := hf.f3
  simp only [Rehab118, hf.f1, CauseBefore, hd, hf.f2]
  exact Or.inl (Nat.lt_of_le_of_lt hle (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .cartelPart
    commence := some 20090716
    causeOn := some 20070520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2016Du59102
