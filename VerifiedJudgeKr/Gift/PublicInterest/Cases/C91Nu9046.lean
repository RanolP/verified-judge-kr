import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1992-02-14 선고 91누9046 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-02-14_91누9046.md` (sha256 `7b6c42ac21797424…`).
문장 대장: `docs/gift48/ledger/91누9046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C91Nu9046

namespace I1

/-!
## 쟁점 91누9046-1 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s10] 원문: "위 차액금을 원고법인의 출연목적에 사용되지 않았다고 한 결론은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "교육기관을 운영하는 사업을 하는 원고법인" -/
  f1 : w.recipient = some .school
  /-- [s9] 원문: "원고법인이 1987.7.16. 사립학교법상의 수익용 기본재산으로서 출연받은" -/
  f2 : w.contributedOn = some 19870716
  /-- [s9] 원문: "이사장인 소외인이 그의 개인통장에 입금하고" -/
  f3 : w.proceedsDiverted = some true
  /-- [s9] 원문: "1990.7.11.에 비로소 원고법인의 장부에 기장하였다면" -/
  f4 : w.returnedOn = some 19900711

theorem holding (w : World) (hf : Findings w) : UnusedInPeriod w := by
  exact ⟨hf.f3, _, _, hf.f2, hf.f4, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .school
    contributedOn := some 19870716
    proceedsDiverted := some true
    returnedOn := some 19900711 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C91Nu9046
