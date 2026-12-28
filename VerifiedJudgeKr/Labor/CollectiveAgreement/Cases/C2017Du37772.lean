import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2019-10-31 선고 2017두37772 (공정대표의무위반시정재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-10-31_2017두37772.md` (sha256 `cfac83f29b14d256…`).
문장 대장: `docs/cba32/ledger/2017두37772.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2017Du37772

namespace I1

/-!
## 쟁점 2017두37772-1 — 검증용(사후 검증)

법원의 결론: 공정대표의무를 위반했다
[s21] 원문: "공정대표의무 위반에 해당한다"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 대법원은 교섭대표노동조합의 대표권이 단체협약의 체결과 구체적 이행에만 미치므로 그 밖의 합의·협의에서 다른 노동조합을 배제하면 위반이라는 법리(s17-s20)를 세웠으나 규칙에 없다. 또 이 판결문의 인정·판단 구절은 그 다른 노동조합이 교섭창구 단일화 절차에 참여했다고 직접 말하지 않는다(participated 없음).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "교섭대표노동조합에만 합의·협의 등의 권한을 부여함" -/
  f1 : w.treatment = some .other
  /-- [s21] 원문: "교섭대표노동조합에만 합의·협의 등의 권한을 부여함" -/
  f2 : w.differed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .other
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두37772-2 — 검증용(사후 검증)

법원의 결론: 공정대표의무를 위반했다
[s24] 원문: "공정대표의무 위반에 해당한다"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 또 이 판결문의 인정·판단 구절은 그 다른 노동조합이 교섭창구 단일화 절차에 참여했다고 직접 말하지 않는다(participated 없음).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "교섭대표노동조합의 창립기념일만을 유급휴일로 지정한 것" -/
  f1 : w.treatment = some .other
  /-- [s24] 원문: "교섭대표노동조합의 창립기념일만을 유급휴일로 지정한 것" -/
  f2 : w.differed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .other
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2017Du37772
