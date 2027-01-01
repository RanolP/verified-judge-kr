import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-02-27 선고 88누1028 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-27_88누1028.md` (sha256 `99289bf90b7f2705…`).
문장 대장: `docs/gift45/ledger/88누1028.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu1028

namespace I1

/-!
## 쟁점 88누1028-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "피고가 증여의제에 관한 같은 법 제32조의2의 규정을 적용하여 원고에게 이 사건 증여세를 과세한 것은 위법하다고 보아야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s10] 원문: "1982.5.20. 원고명의로 소유권이전등기를 하는" -/
  f3 : w.regDate = some 19820520
  /-- [s10] 원문: "원심판결의 별지 제1목록 기재 토지(이하 이 사건 토지라고 한다)를 일단 원고에게 명의신탁하여 1982.5.20. 원고명의로 소유권이전등기를 하는" -/
  f4 : w.asset = .land
  /-- [s10] 원문: "1982.5.20. 원고명의로 소유권이전등기를 하는" -/
  f5 : w.record = .landRegistry
  /-- [s10] 원문: "원고의 승낙 아래" -/
  f6 : w.consent = some true
  /-- [s10] 원문: "1985.4.29. 동인 앞으로 신탁해지를 원인으로 한 소유권이전등기를 마친" -/
  f7 : w.returnKind = .assetToTrustor
  /-- [s10] 원문: "1985.4.29. 동인 앞으로 신탁해지를 원인으로 한 소유권이전등기를 마친" -/
  f8 : w.returnDate = some 19850429
  /-- [s10] 원문: "매도인인 위 소외 2가 그 등기명의를 원고로 할 것을 고집하고 실질소유자 앞으로 등기이전을 하여 주지 아니하기 때문에 이루어진 것으로서" -/
  f9 : w.lentBecause = .transferorRefused

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  refine Or.inr (Or.inr (Or.inr (Or.inr ⟨?_, ?_, Or.inl hf.f9⟩)))
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · simp [Lacks, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19820520
    asset := .land
    record := .landRegistry
    consent := some true
    returnKind := .assetToTrustor
    returnDate := some 19850429
    lentBecause := .transferorRefused }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu1028
