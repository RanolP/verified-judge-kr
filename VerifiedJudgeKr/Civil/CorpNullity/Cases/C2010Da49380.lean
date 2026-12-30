import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2012-11-15 선고 2010다49380 (신주발행무효확인)

원문: precedent-kr `민사/대법원/대법원_2012-11-15_2010다49380.md` (sha256 `29f6e5ca8558d97a…`).
문장 대장: `docs/corpnull429/ledger/2010다49380.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2010Da49380

namespace I1

/-!
## 쟁점 2010다49380-1 — 보정용

법원의 결론: 그 무효사유는 이 소에서 주장할 수 없다
[s11] 원문: "신주발행무효의 소의 출소기간이 경과한 후에 새로운 무효사유를 추가하여 주장하는 것은 허용되지 아니하므로"

이 판결이 스스로 세운 법리로 증명함: new_ground_barred
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 신주발행무효의 소를 제기한 후" -/
  f1 : w.act = some .shares
  /-- [s10] 원문: "이 사건 신주발행무효의 소를 제기한 후" -/
  f2 : w.form = some .nullity
  /-- [s10] 원문: "원고는 2008. 4. 14. 피고 회사를 상대로 이 사건 신주발행무효의 소를 제기한 후" -/
  f3 : w.filedOn = some 20080414
  /-- [s10] 원문: "2009. 11. 30.자 준비서면을 통하여 비로소" -/
  f4 : w.groundOn = some 20091130

theorem holding (w : World) (hf : Findings w) : GroundBarred w := by
  exact Or.inl ⟨Or.inl hf.f1, hf.f2, _, hf.f4, Or.inr ⟨_, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    form := some .nullity
    filedOn := some 20080414
    groundOn := some 20091130 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다49380-2 — 보정용

법원의 결론: 주주의 신주인수권을 침해하지 않았다
[s16] 원문: "이 사건 각 신주발행이 제3자배정에 해당한다거나 무효로 된다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: pro_rata_test
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고 회사 주주들의 주식 보유 비율로 안분하여 주주들에게 신주를 우선 배정하되" -/
  f1 : w.offeredProRata = some true

theorem holding (w : World) (hf : Findings w) : ¬ InfringesPreemption w := by
  exact not_infringes_of_proRata w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    offeredProRata := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2010Da49380
