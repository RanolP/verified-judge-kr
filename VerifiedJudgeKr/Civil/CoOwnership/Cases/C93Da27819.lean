import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1993-12-07 선고 93다27819 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1993-12-07_93다27819.md` (sha256 `53d325229f3c3b69…`).
문장 대장: `docs/coown265/ledger/93다27819.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C93Da27819

namespace I1

/-!
## 쟁점 93다27819-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "재판에 의한 공유물분할에 관한 법리를 오해하여 심리를 미진한 위법이 있다"

**미증명** (court_undetermined): 원심이 든 사정만으로는 현물분할이 불가능하거나 가액이 감손될 염려가 있다고 단정하기 어렵다며 심리미진으로 파기환송했다. 현물분할을 할 수 있는지와 그 방법은 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "대금분할하는 것이 상당하다고 판단하였다" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C93Da27819
