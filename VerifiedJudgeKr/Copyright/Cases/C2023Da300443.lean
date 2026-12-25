import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2025-01-23 선고 2023다300443 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2025-01-23_2023다300443.md` (sha256 `c135b6abe31fabcd…`).
문장 대장: `docs/copyright/ledger/2023다300443.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2023Da300443

namespace I1

/-!
## 쟁점 2023다300443-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s44] 원문: "원고의 공연권을 침해하는 행위에 해당한다"

이 판결이 스스로 세운 법리로 증명함: record_for_sale_meaning
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 신탁관리하는 음악저작물" -/
  f1 : w.managedByClaimant
  /-- [s15] 원문: "2013. 1. 무렵부터" -/
  f2 : w.actDate = some 20130101
  /-- [s15] 원문: "피고 매장의 재생장치를 통해 배경음악으로 재생하였다" -/
  f3 : w.playedMusicInStore
  /-- [s40] 원문: "공연권에 대한 이용허락을 받지는 않았다" -/
  f4 : ¬ w.holderLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 신탁관리하는 음악저작물" -/
  a1 : w.workUndisputed
  /-- [s43] 원문: "시중에 판매할 목적이 아니라 매장 배경음악으로 재생하여 공연하려는 자에게 웹캐스팅 방식으로 제공할 목적" -/
  a2 : w.fixedOnlyForStoreService

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .performance ∧ RecordExemptionInapplicable w := by
  exact ⟨⟨.undisputed ha.a1, .managed hf.f1, .storeMusic hf.f3, .noLicense hf.f4⟩, .storeService 20130101 ha.a2 hf.f2 (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20130101
    managedByClaimant := True
    fixedOnlyForStoreService := True
    playedMusicInStore := True
    holderLicense := False
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2023Da300443
