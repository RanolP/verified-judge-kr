import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-02-27 선고 2012다67061 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2014-02-27_2012다67061.md` (sha256 `3922a76f1405d250…`).
문장 대장: `docs/tort766/ledger/2012다67061.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da67061

namespace I2

/-!
## 쟁점 2012다67061-2 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s33] 원문: "원심의 이러한 조치에는 불법행위로 인한 손해배상청구권의 단기소멸시효의 기산점에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 원고들이 비용을 지출한 때에 손해배상을 소구할 수 있다는 사실을 현실적·구체적으로 인식했다고 단정하기 어렵다고 하고(s31, s32), 불법행위 당시 손해를 알았다는 전제에 선 원심을 파기환송했을 뿐(s33, s41), 원고들이 언제 알았는지와 시효가 완성되지 않았는지는 스스로 결론짓지 않았다. '단정하기 어렵다', '인정할 만한 증거는 보이지 아니한다'는 날짜가 붙은 안 날 판단이 아니고 개별 비용 지출일도 판결문에 없어 knewOn 명제로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고들이 이 사건 소를 제기한 2009. 12. 22." -/
  f1 : w.claimDate = some 20091222
  /-- [s33] 원문: "2006. 12. 22. 이전에 발생한 불법행위로 인한 손해배상청구권" -/
  f2 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20091222 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2012Da67061
