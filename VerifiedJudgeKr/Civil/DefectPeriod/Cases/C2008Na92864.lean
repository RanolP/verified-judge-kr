import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 서울고등법원 2009-07-16 선고 2008나92864 (손해배상(기))

원문: precedent-kr `민사/하급심/서울고등법원_2009-07-16_2008나92864.md` (sha256 `c8acbdd43691666a…`).
문장 대장: `docs/sale573/ledger/2008나92864.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2008Na92864

namespace I1

/-!
## 쟁점 2008나92864-1 — hold-out(사후 검증)

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s39] 원문: "위 피고의 위 주장은 이유 있고, 따라서 원고의 위 주장은 더 나아가 살필 필요없이 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "원고가 위 피고로부터 이 사건 매매 부지를 인도받은 후 즉시 또는 6월 이내에 하자를 발견하여" -/
  f1 : w.basis = some .saleDefect
  /-- [s35] 원문: "피고 기아자동차가 1993. 12. 21. 이 사건 매매부지 중 1/2 지분을 매수할 당시" -/
  f2 : w.contracted.notBefore = some 19931221
  /-- [s39] 원문: "인도받은 후 즉시 또는 6월 이내에 하자를 발견하여 통지하지 아니한 사실을 인정할 수 있으므로" -/
  f3 : w.noticedIn6 = some false
  /-- [s40] 원문: "피고 기아자동차가 이 사건 부지의 오염 및 폐기물 등 매립현황 전부에 관하여 알고 있었다는 점을 인정하기 부족하고 달리 이를 인정할 증거가 없으므로" -/
  f4 : w.sellerKnew ≠ some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "원고와 위 피고가 각 회사인 사실은 앞에서 본 바와 같고" -/
  a1 : w.sellerMerchant
  /-- [s39] 원문: "원고와 위 피고가 각 회사인 사실은 앞에서 본 바와 같고" -/
  a2 : w.buyerMerchant

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Cut w := by
  exact ⟨⟨ha.a1, ha.a2, Or.inl hf.f1, 19931221, Or.inl hf.f2, by decide⟩, Or.inr (Or.inl hf.f3)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    contracted := ⟨some 19931221, none⟩
    noticedIn6 := some false
    sellerMerchant := True
    buyerMerchant := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008나92864-2 — hold-out(사후 검증)

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s41] 원문: "민법 제582조에 의하여 그 권리행사기간이 경과한 점에 의하여도 원고의 위 주장은 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "원고가 위 피고로부터 이 사건 매매 부지를 인도받은 후 즉시 또는 6월 이내에 하자를 발견하여" -/
  f1 : w.basis = some .saleDefect
  /-- [s41] 원문: "원고는 이 사건 부지에 관한 지반조사를 실시하여 늦어도 2005. 5.경 이 사건 부지의 오염 및 폐기물 등 매립현황을 알았다 할 것인데" -/
  f2 : w.knew.by_ = some 20050531
  /-- [s41] 원문: "2006. 1. 27.에 이르러서야 이 사건 소송을 제기하였으므로" -/
  f3 : w.sued = onDay 20060127
  /-- [s41] 원문: "2006. 1. 27.에 이르러서야 이 사건 소송을 제기하였으므로" -/
  f4 : w.demanded.notBefore = some 20060127

theorem holding (w : World) (hf : Findings w) : Lapsed w := by
  refine Or.inl ⟨20050531, 20060127, 6, ?_, by decide, ⟨20060127, 20060127, hf.f4, ?_, by decide, by decide, Or.inl rfl⟩, ?_, by decide⟩
  · simp [StartBy, hf.f1, hf.f2]
  · simp [hf.f3, onDay]
  · simp [AtMost, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    knew := ⟨none, some 20050531⟩
    sued := onDay 20060127
    demanded := ⟨some 20060127, none⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.DefectPeriod.Cases.C2008Na92864
