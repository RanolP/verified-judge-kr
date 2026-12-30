import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1962-11-01 선고 62다575 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_1962-11-01_62다575.md` (sha256 `8c75a9dd42ad79b3…`).
문장 대장: `docs/prov288/ledger/62다575.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C62Da575

namespace I1

/-!
## 쟁점 62다575-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s8] 원문: "원심은 가처분 취소에 관한 법리를 오해한 위법이 있다 할 것이고"

**미증명** (court_undetermined): 대법원은 본안 패소 판결이 상급심에서 취소될 염려가 없으면 사정변경이라는 법리를 말하고, 원심이 이를 오해했다며 파기환송했을 뿐 이 사건에 취소사유가 있는지는 판단하지 않았다(s6·s8). 이 사건의 본안 패소 사실과 취소될 염려에 관한 인정 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원심은 가처분 취소에 관한 법리를 오해한" -/
  f1 : w.measure = some .injunction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := some .injunction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C62Da575
