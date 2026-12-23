import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1996-02-23 선고 95누14756 (제2차납세의무자지정처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1996-02-23_95누14756.md` (sha256 `b5d348f6d0bc5e92…`).
문장 대장: `docs/nts39/ledger/95누14756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C95Nu14756

namespace I2

/-!
## 쟁점 95누14756-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s13] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 법원은 징수부족액 요건에 관한 법리(체납처분을 하면 객관적으로 징수부족액이 생길 것으로 인정되면 족하다)만 말하고 '같은 취지의 원심판단은 정당'하다고 했을 뿐, 이 사건에서 법인 재산이 부족하다고 인정한 구절(insufficient)이 판결문에 없다. 원고의 출자자 지위(주주인지, 지분율, 과점주주 집단), 제2차 납세의무 납부고지일(조문 버전)을 말하는 구절도 없어 Obligor39 w, Liable39 w 어느 것도 증명되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "1992년도 법인세 등의 수시분 부과처분에 있어서의 그 납세의무성립일을 위 회사가 폐업상태에 있을 때인 1992. 9. 30.로 본 것은 정당하고" -/
  f2 : w.accrualDate = 19920930

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accrualDate := 19920930 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C95Nu14756
