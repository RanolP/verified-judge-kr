import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2026-02-26 선고 2024두42963 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-02-26_2024두42963.md` (sha256 `e3720707ecd23108…`).
문장 대장: `docs/pit80/ledger/2024두42963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2024Du42963

namespace I1

/-!
## 쟁점 2024두42963-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s39] 원문: "업종별 경비율을 잘못 적용한 위법이 있어 취소되어야 한다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: officetel
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "주거용 오피스텔(이하 ‘이 사건 오피스텔’이라 한다)" -/
  f1 : w.residentialOfficetel = true
  /-- [s14] 원문: "‘비주거용 건물 개발 및 공급업’(업종코드: 703023)의 경비율을 적용해야 한다는 등의 이유로" -/
  f2 : w.nonResidentialRate = true

theorem holding (w : World) (hf : Findings w) : ResidentialMisclassified w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    residentialOfficetel := true
    nonResidentialRate := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C2024Du42963
