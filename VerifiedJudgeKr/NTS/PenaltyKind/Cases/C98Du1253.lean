import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2000-09-08 선고 98두1253 (담배소비세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-08_98두1253.md` (sha256 `5f5318d9cd7f97f3…`).
문장 대장: `docs/nts47/ledger/98두1253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C98Du1253

namespace I1

/-!
## 쟁점 98두1253-1 — 보정용

법원의 결론: 적법
[s12] 원문: "같은 취지의 원심 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "담배소비세 가산세 180,918,000원을 부과한 사실" -/
  f1 : w.kind = some .tobaccoRelease
  /-- [s16] 원문: "원고가 담배 1,371,000갑을 수입하여 1996. 1. 21.부터 1996. 1. 31.까지 사이에 부산세관 보세구역에서 반출하고도" -/
  f2 : w.tobaccoReleased = some true
  /-- [s16] 원문: "반출신고기한인 1996. 2. 5." -/
  f3 : w.releaseReportDue = some 19960205
  /-- [s16] 원문: "1996. 2. 7.에야 부산시장에게 반출신고를 하였고" -/
  f4 : w.releaseReportedOn = some 19960207

theorem holding (w : World) (hf : Findings w) : Imposable w := by
  unfold Imposable
  simp only [hf.f1]
  exact ⟨hf.f2, 19960205, 19960207, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .tobaccoRelease
    tobaccoReleased := some true
    releaseReportDue := some 19960205
    releaseReportedOn := some 19960207 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C98Du1253
