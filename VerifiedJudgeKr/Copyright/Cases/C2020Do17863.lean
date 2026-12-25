import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2023-12-07 선고 2020도17863 (저작권법위반·부정경쟁방지및영업비밀보호에관한법률위반[외국에서 수입·판매한 만화 캐릭터 미니블록 제품에 대한 배포권 침해 여부가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2023-12-07_2020도17863.md` (sha256 `ad7f55a2e0df5c1b…`).
문장 대장: `docs/copyright/ledger/2020도17863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2020Do17863

namespace I1

/-!
## 쟁점 2020도17863-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s11] 원문: "저작물의 실질적 유사성 판단에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (no_facts): 블록 모형과 캐릭터의 어느 표현이 같은지에 관한 사실이 없다. s10의 "실질적 유사성이 인정된다"는 결론이다. 빠진 사실: 블록 모형과 캐릭터에서 같은 표현.
-/

end I1

namespace I2

/-!
## 쟁점 2020도17863-2 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s31] 원문: "저작권자의 저작재산권을 침해하였다는 취지의 원심의 판단에는"

**미증명** (vocab_gap): 법원이 말한 행위는 수입과 국내 판매(배포)다(s31). 수입(간주침해)과 배포권 비소진은 서지만, 피고인의 국내 판매(s22 '국내에서 이를 다시 판매하였다')를 배포로 옮길 원자 사실이 World에 없어 배포의 침해는 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "‘광동’은 ‘애영’으로부터 중국 내에서만 제품을 판매할 수 있다는 이용 방법 및 조건의 범위 안에서 도라에몽 캐릭터에 관한 이용허락을 받았다" -/
  f1 : w.sellerLicensedOnlyAbroad
  /-- [s23] 원문: "피고인의 위 제품 수입과 양수는 국내에서 이루어졌고, 피고인이 당시 ‘광동’으로부터 중국 내에서 위 제품을 제공받거나 양도받지는 않았다" -/
  f2 : w.soldIntoKoreaDirectly
  /-- [s22] 원문: "‘광동’으로부터 직접 도라에몽 블록 제품 약 960개를 수입하여 국내에서 이를 다시 판매하였다" -/
  f3 : w.importedToDistribute

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "저작권자의 허락 없이" -/
  a1 : ¬ w.holderLicense
  /-- [s21] 원문: "저작권자인 일본" -/
  a2 : w.holderUndisputed
  /-- [s30] 원문: "저작권자의 대한민국에서의 배포권" -/
  a3 : w.workUndisputed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : UnlawfulAct w .importation ∧ NotExhausted w := by
  exact ⟨⟨.undisputed ha.a3, .undisputed ha.a2, .importToDistribute hf.f3, .noLicense ha.a1⟩, .beyondTerritory hf.f1 hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sellerLicensedOnlyAbroad := True
    soldIntoKoreaDirectly := True
    importedToDistribute := True
    holderLicense := False
    holderUndisputed := True
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2020Do17863
