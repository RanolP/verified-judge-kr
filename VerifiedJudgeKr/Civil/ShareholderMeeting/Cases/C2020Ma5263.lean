import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2020-06-11 선고 2020마5263 (주주총회소집허가)

원문: precedent-kr `민사/대법원/대법원_2020-06-11_2020마5263.md` (sha256 `751743ab148bd00c…`).
문장 대장: `docs/shmeet376/ledger/2020마5263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2020Ma5263

namespace I1

/-!
## 쟁점 2020마5263-1 — 검증용(사후 검증)

법원의 결론: 소수주주의 총회 소집청구가 적법하다(허가)
[s17] 원문: "신청인이 여전히 주주이고"

이 판결이 스스로 세운 법리로 증명함: register_collateral
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특별항고인의 발행주식총수 30,000주" -/
  f2 : w.total = some 30000
  /-- [s12] 원문: "특별항고인은 임시주주총회의 소집절차를 밟지 않고 있다" -/
  f3 : w.notConvened = some true
  /-- [s11] 원문: "신청인은 주주명부상 특별항고인의 발행주식총수 30,000주 중 21,300주(이하 ‘이 사건 주식’이라 한다)를 보유하고 있다" -/
  f4 : w.registeredHolding = some 21300

theorem holding (w : World) (hf : Findings w) : RegisterMinority w := by
  exact ⟨21300, 30000, hf.f4, hf.f2, by decide, Or.inl (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    total := some 30000
    notConvened := some true
    registeredHolding := some 21300 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020마5263-2 — 검증용(사후 검증)

법원의 결론: 소수주주의 총회 소집청구가 적법하다(허가)
[s17] 원문: "이 사건 임시주주총회 소집허가 신청이 권리남용에 해당한다고 볼 수 없다"

**미증명** (other): 순환: 권리남용인지가 다툼이고 권리남용이 아니라는 말은 법원의 결론에만 있다. 권리남용 여부를 사실에서 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특별항고인의 발행주식총수 30,000주 중 21,300주(이하 ‘이 사건 주식’이라 한다)를 보유하고 있다" -/
  f1 : w.holding = some 21300
  /-- [s11] 원문: "특별항고인의 발행주식총수 30,000주" -/
  f2 : w.total = some 30000
  /-- [s12] 원문: "특별항고인은 임시주주총회의 소집절차를 밟지 않고 있다" -/
  f3 : w.notConvened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holding := some 21300
    total := some 30000
    notConvened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2020Ma5263
