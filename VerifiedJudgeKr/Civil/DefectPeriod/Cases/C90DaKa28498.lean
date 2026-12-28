import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1990-12-21 선고 90다카28498 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1990-12-21_90다카28498_28504_반소.md` (sha256 `b8d422c06b9f060c…`).
문장 대장: `docs/sale573/ledger/90다카28498.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C90DaKa28498

namespace I1

/-!
## 쟁점 90다카28498-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "매수인의 목적물의 검사와 하자통지의무의 이행여부에 관한 입증책임을 오해한 위법이 있다고 보지 않을 수 없고"

**미증명** (court_undetermined): 검사·통지를 했다는 점의 입증책임이 매수인에게 있다고 하면서, 원심이 그 책임을 거꾸로 보아 항변을 배척했다는 이유로 파기환송했다. 통지를 했는지, 숨은 하자인지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "종류물 매매에 있어서의 매도인의 하자담보책임에 관한 민법의 규정으로서" -/
  f1 : w.basis = some .kindDefect
  /-- [s8] 원문: "1986.8.1부터 10.21.까지 세차례에 걸쳐 유리병 20,022개를 제조하여 피고에게 매도한 사실" -/
  f2 : w.delivered = ⟨some 19860801, some 19861021⟩

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .kindDefect
    delivered := ⟨some 19860801, some 19861021⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C90DaKa28498
