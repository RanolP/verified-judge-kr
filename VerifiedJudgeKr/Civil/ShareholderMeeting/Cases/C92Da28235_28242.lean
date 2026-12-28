import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-10-12 선고 92다28235_28242 (임시주주총회결의부존재확인등,주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1993-10-12_92다28235_28242.md` (sha256 `5d0ceaa1864a50b7…`).
문장 대장: `docs/shmeet376/ledger/92다28235_28242.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da28235_28242

namespace I1

/-!
## 쟁점 92다28235_28242-1 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s8] 원문: "이 사건 제1결의는 법률적으로 부존재하다고 판단하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "개회선언 조차 하지 못하고 산회되었으므로 결국 피고 회사 주주총회회의록에 기재되고" -/
  f1 : w.held = some false
  /-- [s8] 원문: "나머지 일부 소수주주들에게는 그 회의의 참석과 토의, 의결권행사의 기회를 전혀 배제하고" -/
  f2 : w.allAgreed = some false
  /-- [s8] 원문: "나머지 일부 소수주주들에게는 그 회의의 참석과 토의, 의결권행사의 기회를 전혀 배제하고" -/
  f3 : w.soleShareholder = some false

theorem holding (w : World) (hf : Findings w) : Nonexistent w := by
  exact nonexistent_of_not_held w hf.f1 (not_cured w hf.f2 hf.f3)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some false
    allAgreed := some false
    soleShareholder := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92다28235_28242-2 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s13] 원문: "이 사건 제2결의 역시 법률상 결의부존재라고 볼 것인 바"

**미증명** (other): 순환: 소집한 사람에게 소집권한이 있는지가 다툰 점인데 convenor = noAuthority를 받을 구절이 "적법한 주주총회의 소집권자가 될 수 없어"라는 법원의 결론뿐이다. 부존재인 결의로 선임된 대표이사는 소집권한이 없다는 연결이 규칙에 없다. 제2결의의 총회를 소집하기로 한 이사회 결의가 있었는지도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "소외 9, 소외 6 등에 의하여 소집된 주주총회에서 이루어졌다" -/
  f1 : w.held = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C92Da28235_28242
