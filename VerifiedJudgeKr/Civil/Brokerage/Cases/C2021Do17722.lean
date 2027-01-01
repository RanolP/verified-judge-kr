import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2024-07-25 선고 2021도17722 (공인중개사법위반·주택법위반)

원문: precedent-kr `형사/대법원/대법원_2024-07-25_2021도17722.md` (sha256 `6cb8e85c27302184…`).
문장 대장: `docs/broker33/ledger/2021도17722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2021Do17722

namespace I1

/-!
## 쟁점 2021도17722-1 — 검증용(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s44] 원문: "‘관계 법령에서 양도·알선 등이 금지된 부동산의 분양·임대 등과 관련 있는 증서 등의 매매’를 중개한 것으로 보아서는 안 된다"

이 판결이 스스로 세운 법리로 증명함: contract_paper, not_paper
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "구 공인중개사법(2016. 12. 2. 법률 제14334호로 개정되기 전의 것, 이하 ‘구 공인중개사법’이라 한다) 제48조 제3호, 제33조 제5호의" -/
  f1 : w.charge = some .bannedPaper
  /-- [s39] 원문: "피분양자로 당첨된 공소외 2 등은 2016. 6. 9.경 이 사건 아파트의 해당 동·호수를 각 배정받았다" -/
  f2 : w.object = some .designatedUnit
  /-- [s41] 원문: "분양권 명의자 공소외 2 등과 분양권 매수자들 사이의 이 사건 분양권 매매 계약을 알선하였으며" -/
  f3 : w.dealRole = some .intermediary
  /-- [s41] 원문: "이 사건 분양권 매매 계약을 알선하였으며" -/
  f4 : w.stage = some .forming

theorem holding (w : World) (hf : Findings w) : ¬ Violation w := by
  simp [Violation, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .bannedPaper
    object := some .designatedUnit
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2021Do17722
