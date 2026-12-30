import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 서울중앙지방법원 2008-09-03 선고 2006가합7988 (손해배상(기))

원문: precedent-kr `민사/하급심/서울중앙지방법원_2008-09-03_2006가합7988.md` (sha256 `f1777dbf4fc0267b…`).
문장 대장: `docs/sale573/ledger/2006가합7988.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2006GaHap7988

namespace I1

/-!
## 쟁점 2006가합7988-1 — hold-out(사후 검증)

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s60] 원문: "위 피고의 위 주장은 이유 있고, 따라서 원고의 위 주장은 더 나아가 살필 필요 없이 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s60] 원문: "원고가 위 피고로부터 이 사건 매매 부지를 인도받은 후 즉시 또는 6월 이내에 하자를 발견하여" -/
  f1 : w.basis = some .saleDefect
  /-- [s24] 원문: "2002. 2. 15. 피고 기아자동차로부터 이 사건 매매 부지 중 나머지 1/2 지분을 각 매수" -/
  f2 : w.contracted = onDay 20020215
  /-- [s60] 원문: "원고가 위 피고로부터 이 사건 매매 부지를 인도받은 후 즉시 또는 6월 이내에 하자를 발견하여 통지하지 아니한 사실을 인정할 수 있으므로" -/
  f3 : w.noticedIn6 = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s60] 원문: "원고와 위 피고가 각 회사인 사실은 앞에서 본 바와 같고" -/
  a1 : w.sellerMerchant
  /-- [s60] 원문: "원고와 위 피고가 각 회사인 사실은 앞에서 본 바와 같고" -/
  a2 : w.buyerMerchant

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Cut w := by
  exact ⟨⟨ha.a1, ha.a2, Or.inl hf.f1, 20020215, Or.inl (by simp [hf.f2, onDay]), by decide⟩, Or.inr (Or.inl hf.f3)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    contracted := onDay 20020215
    noticedIn6 := some false
    sellerMerchant := True
    buyerMerchant := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2006GaHap7988
