import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 서울고등법원 2012-05-16 선고 2011누41375 (건설업등록말소처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2012-05-16_2011누41375.md` (sha256 `3dc877f651df6d6f…`).
문장 대장: `docs/admappeal27/ledger/2011누41375.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2011Nu41375

namespace I1

/-!
## 쟁점 2011누41375-1 — hold-out(사후 검증)

법원의 결론: 송달되지 않았거나 문제된 날까지 송달의 효력이 생기지 않았다
[s46] 원문: "이 사건 처분은 나머지 절차적 흠 주장을 살필 필요 없이 송달의 효력이 발생하지 않아 위법하다."

**미증명** (vocab_gap): 법원은 피고가 변경등기된 본점 소재지로 우편송달을 하지 않은 채 공고했다는 사실에서 공고 송달의 요건이 없다고 보았다. 어휘 otherAddress는 행정청이 그 주소를 알았거나 가진 기록에 있었다는 것까지 말하는데 판결문에는 변경등기가 마쳐졌다는 사실뿐이어서 옮길 수 없다. 주소를 확인할 수 없는 경우도 송달이 불가능한 경우도 아니라는 법원의 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "그 후 처분 내용을 행정절차법 제14조 제4항에 따라 공고하는 방법으로 송달하였다" -/
  f1 : w.delivery = some .publicNotice
  /-- [s42] 원문: "원고의 종전 본점 소재지, 원고 대표이사 주소지로 송달하였으나 반송되었고" -/
  f2 : w.returned = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivery := some .publicNotice
    returned := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2011Nu41375
