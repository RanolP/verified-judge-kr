import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 광주지법 목포지원 1993-04-30 선고 93카기120 (가압류결정취소)

원문: precedent-kr `민사/하급심/광주지법 목포지원_1993-04-30_93카기120.md` (sha256 `5514f4718f0d49ee…`).
문장 대장: `docs/prov288/ledger/93카기120.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C93KaGi120

namespace I1

/-!
## 쟁점 93카기120-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s10] 원문: "신청인이 이 사건 부동산에 대한 소유권을 회복하였다는 사유만으로는 위 가압류결정에 관하여 이를 취소해야 할 사정의 변경이 있었다고는 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소유권을 회복하였다는 사유만으로는 위 가압류결정에 관하여 이를 취소해야 할 사정의 변경이 있었다고는 볼 수 없다" -/
  f1 : w.ground = some .changed
  /-- [s10] 원문: "1991.1.15. 위 매매계약을 해제하고 위 소유권이전등기의말소를 구한다는 것인바, 그렇다면 신청인은 위 매매계약해제의 의사표시를 하기 전인 1990.4.26. 이 사건 부동산에 관하여 가압류결정을 얻어 1990.4.30. 그 등기를 경료한" -/
  f2 : w.circumstance = some (.saleRescinded 19900430 19910115)

theorem holding (w : World) (hf : Findings w) : w.injunctionFirst = false → ¬ CancelGround w := by
  intro hi h
  simp only [CancelGround, hf.f1, Changed, hf.f2] at h
  rw [hi] at h
  exact absurd h.1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some (.saleRescinded 19900430 19910115) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C93KaGi120
