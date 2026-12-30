import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2000-04-11 선고 99도334 (특정경제범죄가중처벌등에관한법률위반(배임)(일부인정된죄명:배임))

원문: precedent-kr `형사/대법원/대법원_2000-04-11_99도334.md` (sha256 `339b605f28851b1e…`).
문장 대장: `docs/agg3/ledger/99도334.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C99Do334

namespace I1

/-!
## 쟁점 99도334-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s12] 원문: "재산상 이익의 가액을 같은 백미대금의 총액으로 보아 위 같은 법률을 적용한 조치는 모두 위의 법리에 따른 것으로 정당하고"

**미증명** (no_facts): 외상으로 공급한 백미대금의 총액과 거래 기간·날짜를 말하는 구절이 없고 제3조의 몇 호를 적용했는지도 적지 않아 AmountIs와 Applies를 세울 수 없다. s10의 5억 원은 이사회 의결 등이 필요한 거래 약정금액의 기준일 뿐 이득액이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "특정경제범죄가중처벌등에관한법률 제3조에 규정된" -/
  f1 : w.law = .property
  /-- [s12] 원문: "업무상 임무에 위배하여 부당한 외상 거래행위를 함으로써 업무상 배임죄가 성립" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "1998. 12. 30. 선고" -/
  f3 : w.lowerOn = some 19981230
  /-- [s12] 원문: "본인인 조합이 입은 재산상 손해액" -/
  f4 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "피고인들에 대한 이 부분 판시 범죄사실을 유죄로 인정한 원심 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 19981230
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C99Do334
