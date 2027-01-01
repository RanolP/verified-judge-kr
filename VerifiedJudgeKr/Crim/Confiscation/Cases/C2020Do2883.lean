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

**미증명** (no_facts): 원심은 "실질적인 사용 및 처분 권한을 반환"했다고만 했고(s10), 받은 말(라우싱)을 그대로 보관하다가 돌려주었다(.returnedSame)는 말은 없다. 특별검사가 이 부분의 사실인정과 추징의 상대방을 함께 다투었으므로(s11) 권한의 반환을 물건 자체의 반환으로 옮기면 다툰 평가를 전제로 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s10] 원문: "수뢰자인 피고인 1" -/
  f2 : w.side = some .taker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    side := some .taker }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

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

theorem holding (w : World) (hf : Findings w) : ¬ w.timeSpecial → TimeRight w := by
  exact fun hs => Or.inl ⟨hs, Or.inr hf.f2⟩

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
