import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2002-03-15 선고 2000두1850 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-03-15_2000두1850.md` (sha256 `af6ccfe510296f04…`).
문장 대장: `docs/corpnull429/ledger/2000두1850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2000Du1850

namespace I1

/-!
## 쟁점 2000두1850-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s14] 원문: "원고와 소외 2 사이의 의사표시만으로 이루어진 이 사건 주식양도도 소외 회사에 대하여 유효하다고 판단한 것은 위 법리에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: cure_after_six, transfer_by_intent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소외 회사가 1995. 10. 17. 성립된 후" -/
  f1 : w.baseOn = some 19951017
  /-- [s14] 원문: "소외 회사의 성립일로부터 6월이 경과하기 전인 1996. 3. 8. 원고와 소외 2 사이의 의사표시만으로 이루어진 이 사건 주식양도" -/
  f2 : w.transferOn = some 19960308
  /-- [s14] 원문: "현재까지 주권을 발행하지 않은 이상" -/
  f3 : w.certIssued = some false
  /-- [s14] 원문: "성립된 후 6월이 경과하여 현재까지 주권을 발행하지 않은 이상" -/
  f4 : w.sixPassedLater = some true

theorem holding (w : World) (hf : Findings w) : TransferOk w := by
  exact Or.inl ⟨hf.f3, Or.inl ⟨_, hf.f2, by decide⟩, Or.inr (Or.inl hf.f4)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseOn := some 19951017
    transferOn := some 19960308
    certIssued := some false
    sixPassedLater := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2000Du1850
