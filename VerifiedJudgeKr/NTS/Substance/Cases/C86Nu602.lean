import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1987-05-12 선고 86누602 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_86누602.md` (sha256 `c883681902f79d41…`).
문장 대장: `docs/nts14/ledger/86누602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C86Nu602

namespace I1

/-!
## 쟁점 86누602-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s11] 원문: "원심판단에 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: borrowed_name
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "동생되는 소외 고수웅의 명의를 빌어" -/
  f1 : w.nameAgreement
  /-- [s10] 원문: "사업자등록명의자인 소외 고수웅" -/
  f2 : .holder ∈ w.titled
  /-- [s10] 원문: "원고의 책임과 계산아래 두 음식점을 경영" -/
  f3 : .behind ∈ w.operated
  /-- [s10] 원문: "고수웅이가 경영한 것이라는 원고의 주장을 배척" -/
  f4 : w.taxed = some .behind

theorem holding (w : World) (hf : Findings w) : BorrowedNameOperatorTaxable w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.behind],
    nameAgreement := True,
    taxed := some .behind }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C86Nu602
