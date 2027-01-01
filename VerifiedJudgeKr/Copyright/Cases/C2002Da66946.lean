import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2003-03-25 선고 2002다66946 (손해배상(기)등)

원문: precedent-kr `민사/대법원/대법원_2003-03-25_2002다66946.md` (sha256 `bf4a759b5ea9b4cd…`).
문장 대장: `docs/copyright/ledger/2002다66946.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2002Da66946

namespace I1

/-!
## 쟁점 2002다66946-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s8] 원문: "원고의 저작재산권을 침해하였다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: net_broadcast
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "녹화하여 이를 인터넷방송으로 송신" -/
  f1 : w.sentByInternetBroadcast
  /-- [s8] 원문: "원고의 허락 없이" -/
  f2 : ¬ w.holderLicense
  /-- [m1] 원문: "구 저작권법(2000. 1. 12. 법률 제6134호로 개정되기 전의 것) 제2조 제8호" -/
  f3 : w.lawBefore6134

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고의 저작물인" -/
  a1 : w.workUndisputed
  /-- [s8] 원문: "원고의 저작물인" -/
  a2 : w.holderUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .broadcast := by
  exact ⟨.undisputed ha.a1, .undisputed ha.a2, .internetBroadcast hf.f1 hf.f3, .noLicense hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sentByInternetBroadcast := True
    holderLicense := False
    lawBefore6134 := True
    workUndisputed := True
    holderUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2002Da66946
