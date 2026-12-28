import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2020-06-11 선고 2020도2883 (직권남용권리행사방해·강요·강요미수·사기미수·증거인멸교사·특정범죄가중처벌등에관한법률위반(뇌물)·특정범죄가중처벌등에관한법률위반(뇌물)(인정된 죄명: 뇌물수수)·국회에서의증언·감정등에관한법률위반·범죄수익은닉의규제및처벌등에관한법률위반·특정범죄가중처벌등에관한법률위반(알선수재))

원문: precedent-kr `형사/대법원/대법원_2020-06-11_2020도2883.md` (sha256 `42d1a852b5e06ea8…`).
문장 대장: `docs/confisc48/ledger/2020도2883.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2020Do2883

namespace I1

/-!
## 쟁점 2020도2883-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s10] 원문: "수뢰자인 피고인 1로부터 라우싱의 대금 상당액을 추징할 수는 없다고 판단하였고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s10] 원문: "수뢰자인 피고인 1" -/
  f2 : w.side = some .taker
  /-- [s10] 원문: "피고인 1이 증뢰자인 공소외 1 등에게 라우싱에 대한 실질적인 사용 및 처분 권한을 반환하여" -/
  f3 : w.flow = some .returnedSame

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  simp [Collectible, Attributed, TakerKeeps, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    side := some .taker
    flow := some .returnedSame }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020도2883-2 — 검증용(사후 검증)

법원의 결론: 가액 산정의 시점이 옳다
[s11] 원문: "추징의 상대방 및 추징액 산정기준 시기에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: value_near_ruling
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s10] 원문: "원심 판결선고일에 가까운 2020. 2. 10. 기준 원/유로 환율" -/
  f2 : w.valuedAt = some .nearRuling

theorem holding (w : World) (hf : Findings w) : TimeRight w := by
  exact Or.inr (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    valuedAt := some .nearRuling }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2020Do2883
