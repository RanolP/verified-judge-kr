import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1982-07-16 선고 82마카50 (집행방법에관한이의결정)

원문: precedent-kr `민사/대법원/대법원_1982-07-16_82마카50.md` (sha256 `896fafdddd5b62f8…`).
문장 대장: `docs/prov288/ledger/82마카50.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C82MaKa50

namespace I1

/-!
## 쟁점 82마카50-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s12] 원문: "집행기간의 기산일을 위 가처분판결이 선고된 때라고 판단하였음은"

**미증명** (court_undetermined): 공시명령 부분의 집행기간을 선고일부터 센다는 기산일만 판단했다. 집행에 착수한 날과 기간을 넘겼는지는 판결문에 없다. 선고일 기산은 다툰 점인데 notified 필드의 정의가 이미 그렇게 정하고 있어 부분 증명은 그 정의를 따른 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 가처분판결의 주문은" -/
  f1 : w.form = some .judgment
  /-- [s12] 원문: "내용으로서 1982.1.25에 선고되어" -/
  f2 : w.notified = some 19820125

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.duty = some .immediate → ExecStarts w 19820125 := by
  intro h
  simp only [ExecStarts, h]
  exact hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .judgment
    notified := some 19820125 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C82MaKa50
