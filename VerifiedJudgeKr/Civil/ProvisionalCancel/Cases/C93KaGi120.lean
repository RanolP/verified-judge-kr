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

**미증명** (rule_gap): 내세운 사정은 가압류 뒤 매매계약이 해제되어 제3자인 신청인이 채무자를 상대로 등기말소 확정판결을 받고 소유권을 회복했다는 것이다(s10). 법원은 해제로 해제 전의 가압류채권자의 권리를 해할 수 없다(민법 제548조 제1항 단서)는 이유로 배척했다. 규칙의 circumstance에는 보전처분 뒤 목적물 소유권이 제3자에게 돌아간 사정이 없고(earlierJudgment는 보전처분 전의 판결), 이 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소유권을 회복하였다는 사유만으로는 위 가압류결정에 관하여 이를 취소해야 할 사정의 변경이 있었다고는 볼 수 없다" -/
  f1 : w.ground = some .changed
  /-- [s8] 원문: "이 사건 부동산에 관하여 가압류결정을 함으로써" -/
  f2 : w.measure = some .attachment
  /-- [s8] 원문: "이 사건 부동산에 관하여 가압류결정을 함으로써" -/
  f3 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C93KaGi120
