import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2021-04-29 선고 2020두52689 (소득금액변동통지무효확인등청구의소)

원문: precedent-kr `세무/대법원/대법원_2021-04-29_2020두52689.md` (sha256 `f09ff606f342e087…`).
문장 대장: `docs/nts81/ledger/2020두52689.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2020Du52689

namespace I1

/-!
## 쟁점 2020두52689-1 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s26] 원문: "소득금액변동통지 전 과세예고 통지에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 다툼은 소득금액변동통지가 '납세고지하려는 세액'의 납세고지에 해당하는지라는 법 해석 하나다(s22·s23). 규칙 NoticeTarget은 disposition = assessment를 요구하므로 처분 형식만 넣으면 ¬NoticeDefect가 증명되지만, 그러면 다툼의 답이 규칙 정의에 숨어 증명으로 세지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소득금액변동통지를 하였다" -/
  f1 : w.disposition = .incomeNotice
  /-- [s10] 원문: "2016. 5. 12." -/
  f2 : w.dispDate = some 20160512
  /-- [s10] 원문: "상여로 소득처분하는 소득금액변동통지" -/
  f3 : w.dispTax = .withholding
  /-- [s25] 원문: "과세예고 통지의 대상이 아니라는 이유로" -/
  f4 : w.noticeRaised = some [.notTarget]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposition := .incomeNotice
    dispDate := some 20160512
    dispTax := .withholding
    noticeRaised := some [.notTarget] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2020Du52689
