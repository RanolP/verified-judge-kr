import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2000-10-24 선고 98후1358 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_2000-10-24_98후1358.md` (sha256 `20a29a65be877f04…`).
문장 대장: `docs/design33/ledger/98후1358.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C98Hu1358

namespace I1

/-!
## 쟁점 98후1358-1 — hold-out(사후 검증)

법원의 결론: 무효심판을 청구할 이해관계가 없다
[s10] 원문: "심판청구인 2는 이 사건 무효심판을 청구할 적법한 이해관계인이라고 인정하기 어려운바"

**미증명** (no_facts): 법원은 대표이사일 뿐 따로 물품을 생산·판매한다고 볼 자료가 기록에 없다고만 했다. 같은 종류의 물품을 제조·판매하지 않는다고 적극적으로 인정한 것이 아니고, 권리의 대항을 받지 않았다는 인정도 없어 이해관계가 없다는 부정 결론을 끌어낼 수 없다.
-/

end I1

namespace I2

/-!
## 쟁점 98후1358-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "의장의 신규성 및 창작성의 판단에 관한 법리를 오해하고 심리를 다하지 아니하여 심결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 원심이 증거의 열판 의장과 등록의장을 대비조차 하지 않았다는 이유로 파기환송하여 신규성·창작성의 결론을 내지 않았다. 공연실시도 증거의 진정성립이 인정될 경우를 가정해 말했을 뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 등록의장의 출원 전에 공개된" -/
  f1 : w.priorBeforeFiling = some true
  /-- [s13] 원문: "1993. 1. 14. 자 일본국 공개실용신안공보인 갑 제23호증" -/
  f2 : w.priorDate = some 19930114
  /-- [s13] 원문: "일본국 공개실용신안공보인 갑 제23호증" -/
  f3 : w.channel = some .printed
  /-- [s13] 원문: "일본국 공개실용신안공보인 갑 제23호증" -/
  f4 : w.place = some .foreign
  /-- [s13] 원문: "출원 전에 공개된 1993. 1. 14. 자 일본국 공개실용신안공보인" -/
  f5 : w.publiclyIssued = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    priorDate := some 19930114
    channel := some .printed
    place := some .foreign
    publiclyIssued := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C98Hu1358
