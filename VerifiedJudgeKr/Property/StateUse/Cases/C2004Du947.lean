import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2006-09-08 선고 2004두947 (하천무단점용에따른부당이득금부과처분무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2006-09-08_2004두947.md` (sha256 `3d169b56baec3115…`).
문장 대장: `docs/stateprop72/ledger/2004두947.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2004Du947

namespace I1

/-!
## 쟁점 2004두947-1 — 검증용(사후 검증)

법원의 결론: 부과한 자에게 부과 권한이 있다
[s16] 원문: "피고가 이 사건 처분 권한을 적법히 위임받았다고 본 결론은 정당하고"

**미증명** (rule_conflict): Authorized는 하천법에서 하천관리청(riverAuthority)만 부과권자로 본다. 점용료·부당이득금 징수 사무를 조례·규칙으로 위임받은 시장(entrusted)은 규칙대로면 권한이 없다는 결론이 되어 법원과 반대다. 권한이 있다는 답을 맞추려고 피고를 하천관리청으로 적지 않았다(판결문은 하천의 관리청을 원칙적으로 건설교통부장관이라고 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 하천법 제33조 제3항에 기하여 20,979,280원의 부당이득금을 부과하고" -/
  f1 : w.regime = .river
  /-- [s15] 원문: "이에 터잡은 위 징수조례 시행규칙 제2조에서 이를 시장 또는 군수에게 위임하고 있으므로" -/
  f2 : w.levier = some .entrusted
  /-- [s11] 원문: "피고가 1999. 2. 6. 원고에게" -/
  f3 : w.levyDate = some 19990206
  /-- [s11] 원문: "20,979,280원의 부당이득금을 부과하고" -/
  f4 : w.levied = some 20979280

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .river
    levier := some .entrusted
    levyDate := some 19990206
    levied := some 20979280 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2004Du947
