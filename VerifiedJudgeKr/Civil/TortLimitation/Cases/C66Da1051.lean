import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1966-09-20 선고 66다1051 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_1966-09-20_66다1051.md` (sha256 `b48deb4837b86970…`).
문장 대장: `docs/tort766/ledger/66다1051.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C66Da1051

namespace I2

/-!
## 쟁점 66다1051-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s58] 원문: "이러한 판단은 불법행위로 인한 손해배상청구권의 소멸시효의 기산점에 관한 법리를 오해하였다 할 것이다"

**미증명** (court_undetermined): 대법원은 '특별한 사정이 없다면 피고가 지분권을 침해하기 시작하였을 당시에 가해자임을 알았다고 보는 것이 상당하다'며 고소 제기 때(1961년 7월경)를 기산점으로 본 원심을 법리오해로 파기환송했을 뿐, 시효가 완성되었는지는 판단하지 않았다. 침해가 시작된 날을 인정한 구절이 없고(1958.5.1.은 s56의 원고 청구원인에만 나온다), 특별한 사정의 유무도 환송 후 심리에 맡겨져 있어 안 날(knewOn)을 날짜로 옮길 수 없다. 또 1958.5.1.부터 변론종결일까지 계속 생긴 손해금 청구여서 기간별로 나뉘는 손해를 한 쟁점으로 옮길 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s58] 원문: "불법행위로 인한 손해배상청구권의 소멸시효의 기산점" -/
  f1 : w.basis = .tort
  /-- [s55] 원문: "본건소는 1962.11.27.에 제소되었으니" -/
  f2 : w.claimDate = some 19621127

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19621127 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C66Da1051
