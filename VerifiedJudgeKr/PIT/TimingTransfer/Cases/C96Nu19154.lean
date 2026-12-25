import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 1997-06-13 선고 96누19154 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누19154.md` (sha256 `90cbf1a9bd5545e1…`).
원심: 서울고등법원 1996-11-05 선고 96구21043, precedent-kr `세무/하급심/서울고등법원_1996-11-05_96구21043.md` (sha256 `127cd284cc706e83…`).
문장 대장: `docs/pit39/ledger/96누19154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C96Nu19154

namespace I1

/-!
## 쟁점 96누19154-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s9] 원문: "원심의 이와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: disputedClaim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "변호사인 원고가 소외 종중으로부터 소송사건을 수임" -/
  f1 : w.item = Item.personal
  /-- [s9] 원문: "그에 관한 판결이 1995. 2. 19. 확정" -/
  f2 : w.litigationFinal = some 19950219
  /-- [원심 서울고등법원 1996-11-05 선고 96구21043 · a13] 원문: "피고는 원고가 얻게된 위 소득은 1993년도에 귀속될 소득으로 보아"
  상급심에서 파기·배척되지 않음: 처분의 경위다. 대법원은 상고를 기각했다. -/
  f3 : w.year = some 1993
  /-- [원심 서울고등법원 1996-11-05 선고 96구21043 · a13] 원문: "종합소득세 286,849,890원의 부과처분(이하 이 사건 처분이라 한다)을 하였다"
  상급심에서 파기·배척되지 않음: 처분의 경위다. 대법원은 상고를 기각했다. -/
  f4 : w.disp = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "명백히 부당한 것이라고는 보이지 아니하므로" -/
  a1 : w.disputeReasonable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Struck w := by
  exact Or.inl ⟨hf.f4, Or.inl ⟨19950219, Ref.disputed _ hf.f2 ha.a1, 1993, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.personal
    litigationFinal := some 19950219
    year := some 1993
    disp := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C96Nu19154
