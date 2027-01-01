import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1986-09-23 선고 86누109 (연대납세의무자지정처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_86누109.md` (sha256 `83f83746fd6c13f6…`).
문장 대장: `docs/ntc9/ledger/86누109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C86Nu109

namespace I1

/-!
## 쟁점 86누109-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s15] 원문: "이 사건 과세처분이 증여자인 원고에게 적법하게 고지된 바 없어 그 효력이 발생할 수 없다"

이 판결이 스스로 세운 법리로 증명함: donor_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "수증자인 위 임성운에게 증여세(7,188,520원)와 방위세(1,437,700원)의 과세처분을 하였으나" -/
  f1 : w.tax = some .gift
  /-- [s9] 원문: "증여자인 원고에게 위 증여세등의 연대납부의무자임을 통지하고" -/
  f2 : w.donorJoint = true
  /-- [s11] 원문: "국세징수법 제9조에 따른 납세고지가 없었으므로" -/
  f3 : w.collectionNotice = some false

theorem holding (w : World) (hf : Findings w) : NoDisposition w := by
  exact .donor hf.f1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .gift
    donorJoint := true
    collectionNotice := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C86Nu109
