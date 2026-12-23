import VerifiedJudgeKr.Basic

/-!
# 소득세법 제17조(구 제18조·제26조), 시행령 제27조, 법인세법 제16조: 배당소득과 의제배당 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/소득세법/법률/제17조/index.tsv` 등과
`docs/pit17/rules.json`, 버전 표는 `docs/pit17/versions.md`에 있다. 각 정의 옆에 조문 번호와 개정 공포번호·부칙 적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 금액, 주식 수, 사유의 형태, 재원의 이름 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/pit17/rules.json`의 `evaluative` 목록):
   원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/pit17/rules.json`의 `doctrines`에 적는다.

판례 파일(`PIT/Dividend/Cases/`)은 `Findings w`와 `Assessments w`에서 다음 가운데 하나를 증명한다.

* `Dividend w` : 배당소득(의제배당 포함)의 본문 요건을 갖췄다.
* `NotDividend w` : 이 파일이 옮긴 어느 호에도 해당하지 않는다(적용 범위 `Scope w` 안에서만 말한다).
* `Excluded w` : 의제배당에서 빼는 단서에 해당한다.
* 법원이 요건 하나만 판단한 쟁점: `ReductionEvent w`, `BonusParExcluded w`, `BonusParCounted w`, `ParRule w`, `MarketRule w`.

기준일(`eventDate`)은 배당·의제배당 사유가 생긴 날이다. 선고일은 쓰지 않는다. 사람 검토 전이다.

## 옮기지 않은 것

지상배당(1975~1985), 주식 양도 시 유보이익 증가액(1986~1990), 1975~1981년 합병의 '대통령령이 정하는 합병' 단서,
제17조 제1항의 집합투자기구 이익 등 다른 호, 배당가산(제3항), 수입시기, 원천징수, 단기소각주식(시행령 제27조 제3항),
소액주주 취득가액 의제(제7항), 취득가액 불분명 시 액면가액 의제(현행 제5항), 외화 환산, 실질귀속,
분할 시 취득가액 안분(2026두31230), 법률 제22151호(2027. 1. 1. 시행)의 자기주식 취득 의제배당(제2항 제1호 단서·제1호의2).
-/

namespace VJK.PIT.Dividend

/-! ## 원자 사실의 어휘 -/

/-- 돈·재산을 준 쪽의 법적 형태(사실). -/
inductive Payer
  /-- 내국법인. -/
  | domesticCorp
  /-- 외국법인. -/
  | foreignCorp
  /-- 법인으로 보는 단체. -/
  | deemedBody
  /-- 민법상 조합·동업관계(공동사업체). 법인이 아니다. -/
  | partnership
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 배당·의제배당 사유의 형태(사실). 어느 호에 해당하는지는 규칙이 정한다. -/
inductive Event
  /-- 법인의 이익·잉여금이 출자자에게 지급되었다(배당 결의에 따른 지급, 사외유출된 소득의 지급 등). -/
  | distribution
  /-- 주식 소각·자본 감소(결의에 따른 것). -/
  | cancellation
  /-- 퇴사·탈퇴·출자의 감소. -/
  | withdrawal
  /-- 지급자가 출자자로부터 자기 주식을 매매 형식으로 사들였다. -/
  | buyback
  /-- 잉여금을 자본(출자)에 전입해 무상주를 내주었다. -/
  | capitalization
  /-- 해산에 따른 잔여재산 분배. -/
  | liquidation
  /-- 합병으로 소멸한 법인의 주주가 합병 대가를 받았다. -/
  | merger
  /-- 분할(분할합병)로 분할법인의 주주가 분할 대가를 받았다. -/
  | division
  /-- 이 파일이 옮기지 않은 사유. 이 값이면 아무 결론도 증명되지 않는다. -/
  | other
  deriving Repr, DecidableEq

/-- 자본에 전입한 잉여금의 이름(사실: 판결문이 부르는 재원). -/
inductive Source
  /-- 이익잉여금·이익준비금·임의적립금. -/
  | earned
  /-- 주식발행초과금(주식발행액면초과액). -/
  | sharePremium
  /-- 그 밖의 상법 제459조 자본준비금(감자차익 등). -/
  | capitalReserve
  /-- 자기주식소각익. -/
  | treasuryCancelGain
  /-- 합병차익·분할차익(합병·분할평가차익 포함). -/
  | reorgGain
  /-- 자산재평가법에 의한 재평가적립금. -/
  | revaluation
  /-- 그 밖의 잉여금(위 이름으로 불리지 않은 자본잉여금 등). -/
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 판결문이 "구 소득세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`.
  법인세법의 공포번호는 여기에 적지 않는다. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 소득세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  decreeBefore : Option Nat
  /-- 사유 발생일: 배당 지급일, 소각·감자·자본전입 결의일, 합병·분할 등기일, 잔여재산 분배일, 탈퇴일. -/
  eventDate : Date
  -- 지급자, 받은 자, 사유
  payer : Payer
  /-- 받은 자가 지급자의 주주·사원·출자자(구성원)다. -/
  recipientMember : Bool
  event : Event
  /-- `distribution`: 주주총회·이사회의 배당(분배) 결의에 따라 지급했다. -/
  resolved : Bool
  /-- `buyback`: 지급 법인이 사들인 그 주식을 소각(자본감소)하기로 결의했거나 실제로 소각했다. -/
  cancelled : Bool
  -- 받은 대가
  /-- 받은 금전. -/
  cash : Option Won
  /-- 받은 주식·출자지분의 액면가액(출자금액) 합계. -/
  sharesPar : Option Won
  /-- 받은 주식·출자지분의 취득 당시 시가 합계. -/
  sharesMarket : Option Won
  /-- 금전·주식 밖의 재산의 취득 당시 시가. -/
  propertyMarket : Option Won
  -- 취득에 든 금액
  /-- 소각·소멸·감소된 주식(출자)을 취득하려고 실제로 지출한 금액. -/
  paidCost : Option Won
  /-- 그 주식 가운데 무상주(잉여금 자본전입으로 받은 주식)의 액면가액 합계. 무상주가 없으면 0. -/
  bonusPar : Won
  /-- 그 무상주의 재원. -/
  bonusSource : Option Source
  /-- 그 무상주를 받은 자본전입 결의일. -/
  bonusCapDate : Option Date
  -- 자본전입
  /-- 자본에 전입한 잉여금의 이름. -/
  capSource : Option Source
  /-- 전입한 재평가적립금의 바탕인 재평가차액에 자산재평가법 제13조 제1항 제1호 토지의 재평가차액이 들어 있다. -/
  revalLandIncluded : Option Bool
  /-- 자본전입 당시 법인이 자기주식(자기출자지분)을 보유했다. -/
  treasuryHeld : Bool
  /-- 받은 자가 실제로 배정받은 무상주 수. -/
  allotted : Option Nat
  /-- 자기주식을 포함한 모든 주식에 비례해 배정했다면 받았을 무상주 수. -/
  proRata : Option Nat
  -- 해산
  /-- 법률에 따른 조직변경으로 해산했다(상법상 조직변경, 특별법 개폐에 따른 상법상 회사로의 조직변경 등). -/
  orgChange : Bool
  -- 평가적 원시 술어
  /-- [평가][법리] 출자자가 사외유출된 법인의 소득을 확정적으로 자신에게 귀속시켰다(2003두1059). -/
  attributed : Prop
  /-- [평가][법리] 그 주식 매매는 거래의 전체 과정을 실질적으로 볼 때 주식소각·자본 환급(자본거래)을 위한 것이다
  (2001두6227, 2008두19628, 2016두49525). -/
  capitalRefund : Prop
  /-- [평가] 제17조 제1항의 다른 호 소득과 유사한 소득으로서 수익분배의 성격이 있다(현행 제9호, 구 제7호). -/
  profitSharing : Prop
  /-- [평가] 합병·분할이 법인세법 제44조·제46조가 정한 요건(시행령 제27조 제1항 제1호 나목이 가리키는 것)을 갖췄다. -/
  qualifiedReorg : Prop
  /-- [평가] 전입한 재원이 대통령령·법인세법이 정한 요건에 맞아 제2호 단서(의제배당 제외)에 해당한다.
  이 파일이 요건을 옮기지 않은 구간에만 쓴다: 1991년 이후 자기주식소각익, 1999년 이후 합병·분할평가차익,
  1991~1994년 재평가적립금('대통령령이 정하는 법인'), 2012년 이후 주식발행초과금 밖의 자본준비금, `Source.other`. -/
  provisoByDecree : Prop

/-! ## 조문 버전

판결문에 "법률 제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 사유 발생일과 부칙 적용례로 고른다.
표기 n은 "n 직전까지의 개정이 모두 들어간 판"으로 읽는다. 선고일은 쓰지 않는다. -/

/-- 적용되는 소득세법이 개정 `n`(이 조에 관한 적용 시작일 `eff`)을 포함한다. -/
def lawHas (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some m => n < m
  | none => eff ≤ w.eventDate

/-- 적용되는 소득세법이 개정 `n` 전의 것이다. -/
def lawLacks (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some m => m ≤ n
  | none => w.eventDate < eff

/-- 적용되는 소득세법 시행령이 개정 `n`(적용 시작일 `eff`)을 포함한다. -/
def decHas (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.decreeBefore with
  | some m => n < m
  | none => eff ≤ w.eventDate

/-- 적용되는 소득세법 시행령이 개정 `n` 전의 것이다. -/
def decLacks (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.decreeBefore with
  | some m => m ≤ n
  | none => w.eventDate < eff

/-- 이 파일이 말할 수 있는 범위.
* 법률 제2705호(1975. 1. 1. 시행) 이후: 구 제18조·제26조 체계와 제17조 체계.
* 법률 제22151호(부칙 제1조: 2027. 1. 1. 시행) 전: 그 뒤의 제2항 제1호 단서·제1호의2는 옮기지 않았다.
* 합병은 법률 제3472호(1982. 1. 1. 시행) 이후만: 그 전에는 '대통령령이 정하는 합병' 제외 단서가 있었다.
* 사유가 `Event.other`이면 범위 밖이다. -/
def Scope (w : World) : Prop :=
  lawHas w 2705 19750101 ∧ lawLacks w 22151 20270101 ∧ w.event ≠ .other ∧
    (w.event = .merger → lawHas w 3472 19820101)

/-! ## 지급자: 제17조 제1항 제1호·제2호·제6호, 제2항 각 호 -/

/-- 지급자가 법인(내국법인, 외국법인) 또는 법인으로 보는 단체다.
제17조 제1항 제1호·제2호·제6호(구 제18조 제1항)와 제2항 각 호는 법인과 그 주주·사원·출자자 사이의 것이다.
[법리] 조합체의 소득은 조합원에게 곧바로 귀속하므로 조합원이 조합체에서 받는 것은 배당소득이 아니다(2012두8977, 2013두21038). -/
def CorpPayer (w : World) : Prop :=
  w.payer = .domesticCorp ∨ w.payer = .foreignCorp ∨ w.payer = .deemedBody

/-! ## 이익·잉여금의 배당·분배: 제17조 제1항 제1호·제2호·제6호 (구 제18조 제1항 제1호) -/

/-- 법인의 이익·잉여금의 배당 또는 분배를 받았다.
[법리] 출자자가 사외유출된 법인의 소득을 확정적으로 자신에게 귀속시켰으면 주주총회 결의, 배당가능이익, 출자비율과
관계없이 배당소득으로 추인한다(2003두1059). 판결이 둔 '특별한 사정' 유보는 옮기지 않았다. -/
def Distribution (w : World) : Prop :=
  w.event = .distribution ∧ CorpPayer w ∧ w.recipientMember = true ∧ (w.resolved = true ∨ w.attributed)

/-! ## 받은 대가의 평가: 시행령 제27조 제1항 (구 시행령 제50조 제1항 제1호) -/

/-- 받은 주식을 액면가액(출자금액)으로 평가한다.
* 대통령령 제15969호(부칙 제1조: 1999. 1. 1. 시행) 전: 모든 사유에서 액면가액(대통령령 제14467호 제27조 제1항 제1호,
  그 전은 구 시행령 제50조 제1항 제1호: 93누12961·92누4116이 인용한 내용으로만 확인).
* 그 뒤: 자본전입으로 받은 주식(제1호 가목).
* 그 뒤 합병·분할: 법인세법 요건을 갖춘 경우. 대통령령 제17032호(부칙 제7조: 2001. 1. 1. 이후 최초 의제배당분)부터는
  시가가 액면가액보다 클 때만. 대통령령 제22185호(부칙 제1조 단서·제3조: 2010. 7. 1. 이후 합병·분할분)부터는
  종전 주식의 취득가액으로 평가하므로 액면가액 평가가 없다. -/
def ParRule (w : World) : Prop :=
  decLacks w 15969 19990101 ∨ w.event = .capitalization ∨
  ((w.event = .merger ∨ w.event = .division) ∧ w.qualifiedReorg ∧ decLacks w 22185 20100701 ∧
    (decLacks w 17032 20010101 ∨ ∃ p m, w.sharesPar = some p ∧ w.sharesMarket = some m ∧ p < m))

/-- 받은 주식을 취득 당시의 시가로 평가한다(대통령령 제15969호 이후 제27조 제1항 제1호 나목·라목).
* 소각·감자·퇴사·탈퇴·해산.
* 합병·분할: 법인세법 요건을 갖추지 못한 경우. 제17032호부터 제22185호 전까지는 요건을 갖췄어도 시가가 액면가액 이하인 경우.
법인 주주의 주식 소각도 취득 당시 시가다(구 법인세법 시행령 제14조 제1항 제1호 다목: 2006두3711이 인용한 내용으로만 확인). -/
def MarketRule (w : World) : Prop :=
  decHas w 15969 19990101 ∧
  (w.event = .cancellation ∨ w.event = .withdrawal ∨ w.event = .buyback ∨ w.event = .liquidation ∨
    ((w.event = .merger ∨ w.event = .division) ∧
      (¬ w.qualifiedReorg ∨
        (decHas w 17032 20010101 ∧ decLacks w 22185 20100701 ∧
          ∃ p m, w.sharesPar = some p ∧ w.sharesMarket = some m ∧ m ≤ p))))

/-- `v`는 받은 대가(또는 그 일부)의 법정 평가액이다. 대가의 각 부분은 0 이상이므로
한 부분이 취득에 든 금액을 넘으면 합계도 넘는다. -/
inductive Received (w : World) : Won → Prop
  /-- 금전. -/
  | cash (v : Won) : w.cash = some v → Received w v
  /-- 주식을 액면가액으로 평가하는 경우. -/
  | sharesPar (v : Won) : w.sharesPar = some v → ParRule w → Received w v
  /-- 주식을 취득 당시 시가로 평가하는 경우. -/
  | sharesMarket (v : Won) : w.sharesMarket = some v → MarketRule w → Received w v
  /-- 그 밖의 재산은 취득 당시 시가(제27조 제1항 제2호). -/
  | property (v : Won) : w.propertyMarket = some v → Received w v

/-! ## 자본전입 재원과 단서: 제17조 제2항 제2호 (구 제26조 제1항 제2호) -/

/-- 재원의 이름이 적용 버전의 제2호 단서가 든 것이다(재평가적립금의 토지분 구분은 `Proviso`에서 본다).
* 자본준비금: 법률 제3098호(1978. 12. 5. 공포·시행, 이 조 적용례 없음)부터.
  법률 제11146호(2012. 1. 1. 시행)부터는 '대통령령으로 정하는 것'(시행령 제27조 제4항 → 법인세법 제17조 제1항 각 호)이어야
  하는데, 주식발행액면초과액(같은 항 제1호)만 옮겼다.
* 자기주식소각익: 법률 제4281호(부칙 제6조 제1항: 1991. 1. 1. 이후 자본전입 결정분)부터 요건(소각 후 2년 등)이 붙는다.
* 합병·분할평가차익: 법률 제5580호(부칙 제4조 제1항: 1999. 1. 1. 이후)부터 대통령령 요건이 붙는다.
* 재평가적립금: 법률 제3175호(1980. 1. 1. 시행)부터. 법률 제4281호부터 법률 제4803호(제17조 제2항은 부칙 제1조 단서로
  1995. 1. 1. 시행) 전까지는 '대통령령이 정하는 법인'만.
법률 제4803호보다 앞선 개정의 시행일·적용례는 `docs/pit17/versions.md`의 표를 따랐고 이번에 원문으로 다시 확인하지 못했다. -/
def ProvisoCat (w : World) : Source → Prop
  | .earned => False
  | .sharePremium => lawHas w 3098 19781205
  | .capitalReserve => lawHas w 3098 19781205 ∧ (lawLacks w 11146 20120101 ∨ w.provisoByDecree)
  | .treasuryCancelGain => lawHas w 3098 19781205 ∧ (lawLacks w 4281 19910101 ∨ w.provisoByDecree)
  | .reorgGain => lawHas w 3098 19781205 ∧ (lawLacks w 5580 19990101 ∨ w.provisoByDecree)
  | .revaluation =>
    lawHas w 3175 19800101 ∧
      (lawLacks w 4281 19910101 ∨ lawHas w 4803 19950101 ∨ w.provisoByDecree)
  | .other => w.provisoByDecree

/-- 전입한 재원이 제2호 단서에 해당해 그 무상주 가액 전부가 의제배당에서 빠진다.
재평가적립금은 법률 제5580호(부칙 제4조 제1항: 1999. 1. 1. 이후 최초 자본전입분)부터 토지(자산재평가법 제13조 제1항
제1호)의 재평가차액 상당액을 단서에서 뺀다.
[법리] 토지분과 기타자산분 재평가차액이 함께 든 재평가적립금의 일부를 전입하면 법인이 임의로 기타자산분만 전입한 것으로
구분할 수 없고, 전입액을 재평가차액 비율로 안분한 토지분 상당액이 의제배당이다(2003두9596. 시행령 제27조 제5항은
대통령령 제16664호로 2000. 1. 1. 신설). 그래서 토지분이 들어 있지 않을 때만 전부가 단서에 든다. -/
def Proviso (w : World) (s : Source) : Prop :=
  ProvisoCat w s ∧ (s = .revaluation → lawHas w 5580 19990101 → w.revalLandIncluded = some false)

/-- 재원 `s`가 자본전입일 `d` 당시 제2호 단서에 들어 의제배당에서 빠졌다(날짜만으로 정해지는 구간만 옮겼다).
[법리] 무상주가 단서에 해당하는지는 그 무상주를 받을 당시의 조문으로 본다(2007두10211). -/
def ProvisoAt (d : Date) : Source → Prop
  | .earned => False
  | .sharePremium => 19781205 ≤ d
  | .capitalReserve => 19781205 ≤ d ∧ d < 20120101
  | .treasuryCancelGain => 19781205 ≤ d ∧ d < 19910101
  | .reorgGain => 19781205 ≤ d ∧ d < 19990101
  | .revaluation => (19800101 ≤ d ∧ d < 19910101) ∨ (19950101 ≤ d ∧ d < 19990101)
  | .other => False

/-! ## 취득에 든 금액: 제17조 제2항 제1호·제3호·제4호·제6호, 시행령 제27조 제2항 -/

/-- 소각·소멸 주식에 든 무상주의 액면가액은 '취득하기 위하여 소요된(사용한) 금액'에 넣지 않는다. -/
inductive BonusParExcluded (w : World) : Prop
  /-- 시행령 제27조 제2항(제2호 단서로 받은 주식은 구주식 장부가액을 나눌 뿐이다).
  [법리] 단서 해당 여부는 무상주를 받을 당시 조문으로 본다(2007두10211). -/
  | atCap (s : Source) (d : Date) : w.bonusSource = some s → w.bonusCapDate = some d →
      ProvisoAt d s → BonusParExcluded w
  /-- [법리] '소요된 금액'은 실제로 지출한 금액이고, 단서가 든 자본준비금·재평가적립금의 자본전입으로 받은 무상주의
  액면가액은 여기에 들지 않는다(90누2154, 91누9886, 91누9916, 91누9824, 92누4116).
  이 판결들이 다룬 버전(법률 제3175호 이후, 제4281호 전의 구 제26조 제1항 제2호 단서)에만 둔다. -/
  | oldProviso (s : Source) : w.bonusSource = some s → lawHas w 3175 19800101 →
      lawLacks w 4281 19910101 → ProvisoCat w s → BonusParExcluded w

/-- 무상주의 액면가액을 '소요된 금액'에 넣는다.
[법리] 이익준비금(이익잉여금)의 자본전입으로 받은 무상주는 전입 결정일에 액면가액이 의제배당소득으로 확정되어
과세대상이 되므로 취득비용으로 공제한다. 과세관청이 실제로 과세했는지와 관계없다(92누4116). -/
def BonusParCounted (w : World) : Prop := w.bonusSource = some .earned

/-- `c`는 그 주식(출자)을 취득하기 위하여 소요된(사용한) 금액이다.
[법리] 실제로 지출한 금액을 뜻한다(90누2154). -/
inductive CostBasis (w : World) : Won → Prop
  /-- 무상주가 없다. -/
  | paid (c : Won) : w.paidCost = some c → w.bonusPar = 0 → CostBasis w c
  /-- 무상주의 액면가액을 넣지 않는 경우. -/
  | bonusExcluded (c : Won) : w.paidCost = some c → BonusParExcluded w → CostBasis w c
  /-- 무상주의 액면가액을 넣는 경우. -/
  | bonusCounted (c : Won) : w.paidCost = some c → BonusParCounted w → CostBasis w (c + w.bonusPar)

/-- 받은 대가가 취득에 든 금액을 넘는다(제2항 제1호·제3호·제4호·제6호의 "초과하는 금액"이 있다). -/
def Exceeds (w : World) : Prop := ∃ r c, Received w r ∧ CostBasis w c ∧ c < r

/-! ## 의제배당 각 호: 제17조 제2항 (구 제26조 제1항), 법인세법 제16조 제1항

법인 주주(법인세법 제16조 제1항 각 호, 법률 제5581호 이후)는 현행 문언이 소득세법 제17조 제2항 각 호와 같은 구조임을
확인하고 같은 규칙을 쓴다. 구 법인세법 제19조(1998년까지)는 확인하지 못했다. -/

/-- 제1호의 사유(주식의 소각, 자본의 감소, 퇴사·탈퇴, 출자의 감소)가 있다.
[법리] 주식 매도가 자산거래인 양도인지 자본거래인 소각·자본 환급인지는 계약서의 형식만이 아니라 당사자의 의사,
계약체결 경위, 대금 결정방법, 거래의 경과 등 거래의 전체 과정을 실질적으로 파악해 판단한다
(2001두6227, 2008두19628, 2016두49525). 이 종합 판단은 원자 사실로 풀리지 않아 `capitalRefund`로 받는다.
조문이 "소각이나 자본의 감소로 인하여"라고 하므로 매매 형식이면 그 주식의 소각(자본감소)이 있어야 한다. -/
def ReductionEvent (w : World) : Prop :=
  CorpPayer w ∧
    (w.event = .cancellation ∨ w.event = .withdrawal ∨
      (w.event = .buyback ∧ w.cancelled = true ∧ w.capitalRefund))

/-- 제1호(구 제26조 제1항 제1호): 소각·감자·퇴사·탈퇴로 받은 가액이 취득에 든 금액을 넘는다. -/
def ReductionDeemed (w : World) : Prop :=
  ReductionEvent w ∧ w.recipientMember = true ∧ Exceeds w

/-- 제2호 본문(구 제26조 제1항 제2호 본문): 법인의 잉여금을 자본에 전입해 주식을 받았다.
[법리] '잉여금'은 기업회계상 의미(순자산액에서 자본금을 뺀 액수)이고 세무조정을 거친 뒤의 것으로 좁히지 않는다(2026두30733).
단서는 `Proviso`·`Excluded`에 따로 둔다. -/
def CapBody (w : World) : Prop :=
  w.event = .capitalization ∧ CorpPayer w ∧ w.recipientMember = true ∧ ∃ s, w.capSource = some s

/-- 제5호(구 제26조 제1항 제5호, 법률 제4281호 부칙 제6조 제1항: 1991. 1. 1. 이후 자본전입 결정분):
법인이 자기주식을 보유한 채 제2호 단서의 재원을 자본전입해, 다른 주주가 지분비율보다 많은 무상주를 배정받았다.
[법리] 자기주식 취득 제한이라는 법령상 제한 때문에 자기주식에 배정하지 못한 경우에도 적용한다(2005두8924, 2003두7224).
그래서 미배정의 이유는 요건에 없다. 재평가적립금은 토지분이 섞였어도 초과 배정분은 제2호 또는 이 호로 의제배당이
되므로 여기서는 재원의 이름(`ProvisoCat`)만 본다. -/
def TreasuryDeemed (w : World) : Prop :=
  w.event = .capitalization ∧ CorpPayer w ∧ w.recipientMember = true ∧ lawHas w 4281 19910101 ∧
    w.treasuryHeld = true ∧ (∃ s, w.capSource = some s ∧ ProvisoCat w s) ∧
    ∃ a p, w.allotted = some a ∧ w.proRata = some p ∧ p < a

/-- 제3호(구 제26조 제1항 제3호): 해산에 따른 잔여재산 분배로 받은 가액이 취득에 든 금액을 넘는다. -/
def LiquidationDeemed (w : World) : Prop :=
  w.event = .liquidation ∧ CorpPayer w ∧ w.recipientMember = true ∧ Exceeds w

/-- 제4호(구 제26조 제1항 제4호, 단서 삭제는 법률 제3472호): 합병 대가가 소멸법인 주식의 취득에 든 금액을 넘는다. -/
def MergerDeemed (w : World) : Prop :=
  w.event = .merger ∧ lawHas w 3472 19820101 ∧ CorpPayer w ∧ w.recipientMember = true ∧ Exceeds w

/-- 제6호(법률 제5580호 부칙 제4조 제2항: 1998. 1. 1. 이후 분할분): 분할 대가가 분할법인 주식(존속분할이면
소각 등으로 감소된 주식)의 취득에 든 금액을 넘는다. -/
def DivisionDeemed (w : World) : Prop :=
  w.event = .division ∧ lawHas w 5580 19980101 ∧ CorpPayer w ∧ w.recipientMember = true ∧ Exceeds w

/-- 유사 소득(현행 제17조 제1항 제9호, 구 제7호): 다른 호의 소득과 유사한 소득으로서 수익분배의 성격이 있다.
[법리] 조합원이 조합체에서 받는 것은 수익분배가 아니다. 탈퇴 조합원이 지분의 계산으로 얻는 소득은 탈퇴 당시
조합재산의 구성에 따라 사업소득·양도소득이 될 뿐이다(2012두8977, 2013두21038).
이 호의 신설 시기는 확인하지 못해 버전 조건을 두지 않았다. -/
def Similar (w : World) : Prop := w.payer ≠ .partnership ∧ w.profitSharing

/-! ## 결론 술어 -/

/-- 이 파일이 옮긴 호 가운데 하나의 본문 요건을 갖췄다. -/
def Core (w : World) : Prop :=
  Distribution w ∨ ReductionDeemed w ∨ CapBody w ∨ TreasuryDeemed w ∨ LiquidationDeemed w ∨
    MergerDeemed w ∨ DivisionDeemed w ∨ Similar w

/-- 배당소득(의제배당 포함)에 해당한다(본문 요건).
단서(`Excluded`)는 여기에 넣지 않는다. 단서가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다. -/
def Dividend (w : World) : Prop := Scope w ∧ Core w

/-- 이 파일이 옮긴 어느 호에도 해당하지 않는다. 범위(`Scope`) 안에서만 말한다. -/
def NotDividend (w : World) : Prop := Scope w ∧ ¬ Core w

/-- 의제배당에서 빼는 단서에 해당한다.
* 제2호 단서: 전입 재원이 `Proviso`에 든다. (제5호는 단서 재원을 전제로 하므로 `TreasuryDeemed`와 함께 성립할 수 있다.)
* 제3호 단서(법률 제8825호 부칙 제5조: 2008. 1. 1. 이후 최초 조직변경분): 법률에 따른 조직변경. -/
def Excluded (w : World) : Prop :=
  (w.event = .capitalization ∧ ∃ s, w.capSource = some s ∧ Proviso w s) ∨
  (w.event = .liquidation ∧ lawHas w 8825 20080101 ∧ w.orgChange = true)

/-! ## 규칙에 관한 일반 정리 -/

/-- 범위 안에서 어느 한 호의 요건을 갖추면 배당소득이다. -/
theorem dividend_of_distribution (w : World) (hs : Scope w) (h : Distribution w) : Dividend w :=
  ⟨hs, Or.inl h⟩

theorem dividend_of_reduction (w : World) (hs : Scope w) (h : ReductionDeemed w) : Dividend w :=
  ⟨hs, Or.inr (Or.inl h)⟩

theorem dividend_of_cap (w : World) (hs : Scope w) (h : CapBody w) : Dividend w :=
  ⟨hs, Or.inr (Or.inr (Or.inl h))⟩

theorem dividend_of_treasury (w : World) (hs : Scope w) (h : TreasuryDeemed w) : Dividend w :=
  ⟨hs, Or.inr (Or.inr (Or.inr (Or.inl h)))⟩

theorem dividend_of_liquidation (w : World) (hs : Scope w) (h : LiquidationDeemed w) : Dividend w :=
  ⟨hs, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))⟩

theorem dividend_of_merger (w : World) (hs : Scope w) (h : MergerDeemed w) : Dividend w :=
  ⟨hs, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))⟩

theorem dividend_of_division (w : World) (hs : Scope w) (h : DivisionDeemed w) : Dividend w :=
  ⟨hs, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))⟩

/-- 지급자가 조합(공동사업체)이면 어느 호에도 해당하지 않는다. -/
theorem not_core_of_partnership (w : World) (h : w.payer = .partnership) : ¬ Core w := by
  have hc : ¬ CorpPayer w := by simp [CorpPayer, h]
  intro hcore
  rcases hcore with d | r | c | t | l | m | v | s
  · exact hc d.2.1
  · exact hc r.1.1
  · exact hc c.2.1
  · exact hc t.2.1
  · exact hc l.2.1
  · exact hc m.2.2.1
  · exact hc v.2.2.1
  · exact s.1 h

theorem notDividend_of_partnership (w : World) (hs : Scope w) (h : w.payer = .partnership) :
    NotDividend w :=
  ⟨hs, not_core_of_partnership w h⟩

/-- 대가의 한 부분이 취득에 든 금액을 넘으면 초과액이 있다. -/
theorem exceeds_intro (w : World) (r c : Won) (hr : Received w r) (hc : CostBasis w c) (h : c < r) :
    Exceeds w :=
  ⟨r, c, hr, hc, h⟩

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  eventDate := 20000101
  payer := .domesticCorp
  recipientMember := true
  event := .distribution
  resolved := false
  cancelled := false
  cash := none
  sharesPar := none
  sharesMarket := none
  propertyMarket := none
  paidCost := none
  bonusPar := 0
  bonusSource := none
  bonusCapDate := none
  capSource := none
  revalLandIncluded := none
  treasuryHeld := false
  allotted := none
  proRata := none
  orgChange := false
  attributed := False
  capitalRefund := False
  profitSharing := False
  qualifiedReorg := False
  provisoByDecree := False

end VJK.PIT.Dividend
