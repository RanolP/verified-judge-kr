import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-10-11 선고 2011도6873 (공인중개사의 업무 및 부동산거래신고에 관한 법률 위반)

원문: precedent-kr `형사/대법원/대법원_2012-10-11_2011도6873.md` (sha256 `7bd3e19141ba0ed0…`).
문장 대장: `docs/broker33/ledger/2011도6873.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Do6873

namespace I1

/-!
## 쟁점 2011도6873-1 — 보정용

법원의 결론: 공소시효가 완성되었다(면소)
[s15] 원문: "3년의 공소시효가 지난 2010. 4. 23. 제기되었음을 이유로 면소를 선고한 제1심판결을 그대로 유지한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: limitation_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인들의 중개행위가 종료된 2007. 3.경" -/
  f1 : w.dealRole = some .intermediary
  /-- [s16] 원문: "제48조 제3호 위반죄의 공소시효에 관한 법리를" -/
  f2 : w.charge = some .bannedPaper
  /-- [s15] 원문: "피고인들의 중개행위가 종료된 2007. 3.경" -/
  f3 : ∃ e, w.brokerageEnded = some e ∧ e ≤ 20070331
  /-- [s15] 원문: "2010. 4. 23. 제기되었음" -/
  f4 : w.indictedOn = some 20100423

theorem holding (w : World) (hf : Findings w) : ProsecutionBarred w := by
  obtain ⟨e, he, hle⟩ := hf.f3
  exact ⟨hf.f2, e, 20100423, he, hf.f4, Nat.lt_of_le_of_lt hle (by decide), Nat.le_trans (Nat.add_le_add_right hle 30000) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    charge := some .bannedPaper
    brokerageEnded := some 20070331
    indictedOn := some 20100423 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2011Do6873
