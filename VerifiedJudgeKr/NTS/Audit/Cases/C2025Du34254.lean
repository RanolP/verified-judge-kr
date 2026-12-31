import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2025-12-04 선고 2025두34254 (법인세부과처분무효확인[과세전적부심사를 거치지 않고 곧바로 한 과세처분의 무효확인을 구하는 사건])

원문: precedent-kr `세무/대법원/대법원_2025-12-04_2025두34254.md` (sha256 `e8dc6c56d588ae78…`).
문장 대장: `docs/nts81/ledger/2025두34254.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2025Du34254

namespace I1

/-!
## 쟁점 2025두34254-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s22] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 국세기본법 시행령 제12조의3 제2항 제3호 등에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: clawback_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "과세예고통지가 이루어진 2022. 6. 21." -/
  f1 : w.noticeDate = some 20220621
  /-- [s21] 원문: "위 과세예고통지일과 같은 날 이 사건 처분" -/
  f2 : w.dispDate = some 20220621
  /-- [s21] 원문: "청구기간이 도과하기 전에" -/
  f3 : w.reviewStage = some .beforeClaimDeadline
  /-- [s20] 원문: "국세기본법 제81조의15 제3항 제3호에 따라" -/
  f4 : w.waitRaised = some [.limitation]
  /-- [s19] 원문: "본점 소재지를 수도권으로 이전함에 따라 발생한 법인세 납부의무" -/
  f5 : w.clawback = some .hqReturn
  /-- [s19] 원문: "2017 사업연도 법인세 신고기한의 다음 날인 2018. 4. 1." -/
  f6 : w.breachYearDueNext = some 20180401

theorem holding (w : World) (hf : Findings w) : ClawbackWaitDefect w := by
  refine ⟨Or.inr hf.f3, ⟨_, hf.f3, by decide⟩, hf.f4, 20220621, 20230331, hf.f1, ?_, by decide⟩
  simp [clawbackEnd, clawbackStart, hf.f5, hf.f6, dayBefore, monthDays]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := some 20220621
    dispDate := some 20220621
    reviewStage := some .beforeClaimDeadline
    waitRaised := some [.limitation]
    clawback := some .hqReturn
    breachYearDueNext := some 20180401 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2025Du34254
