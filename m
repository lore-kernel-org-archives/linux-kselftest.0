Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533736;
	b=aXTDCdciFJM+aMNJCdfouwYif9dpiKedQM7KhJB0Vb4fK67hvmZeWz12GLp2uIJBVH61
	 UByutYuWuv586LQNifXYZFhXOic0TgnYtrEq6KVBDqd9kECLdK590qNqVT0+JbqwjGv+U
	 e8yWYgTle26izcZ/9LfoYbptrLeAeEWfXrmSO5vA8lI9238bYLCYc+iRR6D0N2UmoWKXh
	 igbbqGQ3GpKe67Ssb3CQxyXyXZxtZ+Y9IDAIaMTwqSfFN4lDL+OITZ6bsTL6QkLvyZrRF
	 JE1mJwEbnwWN1r+gtCizjxQ29841GWZFl/HFmRyaxHYedCr4nW5YCeZV13q0yhIEx+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=th2Qe7tDSKyNX/D6Ai+sDYfVo0Y8D+hjmhfIMFj2BKY=;
	b=CiSbmNkf8ojlLK8OXNwrZ31tj7a1eJ6IPQL2g6HXdrHrhd24hLyhsVxyVhn4/ky+uD1d
	 /R31hN1CmJaVCDb+RWNUjDyodCwmOYZOAT3Jd03h31GONkSFoTKW2kIvFYmhz7uxOi/v5
	 mw4ClKkVFnZdXh44nfunp2xeSoESpGIz4VkEoWwNoGSzKQulYxFfguXkdzmRGpkEQEfp5
	 rZfHMptzlspbiZEFWpIq/IFfyrOjLFD8uNTxVAS9iGkLYbFqOwUahl14g3W7rRAwA1PdL
	 VEPQXKGexIReBp4zDxhQNUub01PjYcsMdnHFiBHWWxwl2/rDL7lR0w0jR6iuk9GtQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2Y+ZfvO;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A62606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2Y+ZfvO
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso1145172eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533734; x=1798138534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=th2Qe7tDSKyNX/D6Ai+sDYfVo0Y8D+hjmhfIMFj2BKY=;
        b=k2Y+ZfvOIKaZ0sbRrRzh1I1RCFZnvefTAHF8IA7yK0DjJbzd8tyN8ZjSeCvYQkejVo
         0Kr2Hc+Oeds+BRXkyv/e9FLkexJG00gheZhIMpgzd61GZY4m3llvBoYzV1Kte7ltNr0P
         LxicHS7bV4JecQe6QFjWFi5DcreJWZrPlTDfI2hh6EKHZQ594/6Ug3DbemeRHqzJ6YYN
         xmHm/tp2pOeWWlei0q8zEwaV6BEyNw4QhXL7oWUqvN+TBBpZ+8DaMSDLkx8aMrjcwP1q
         ZAkrv6w7miMEelXw1n06cN0KTOBOHwXtp+8+HRXUM0/g2MDAX+vvxJv1clZTEGbQFaey
         Jmgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533734; x=1798138534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=th2Qe7tDSKyNX/D6Ai+sDYfVo0Y8D+hjmhfIMFj2BKY=;
        b=GVqwR8fYtXIG+oaycVHOSVcvboCNFS8EilaXgDZiNITPZNpEdcyAIgaTyN57zTP/mJ
         UqoXkqqn8xkrD1Y1IS8JTlH6MCnAxcVLS/3LS4QCGsWBAA7BOzUgZhhT0aX/IbAUx0B4
         gieGL26u+kmlvuRgREAGoPXLo83q6K0U45mwLBEdU35Buob+DtVS/al96sH9OINhwcec
         iuhUFRODYYnu+d+ABFmtSeQbZAGWaZvI0rhVeOBqAHZPyo8vw7ULt9MAl8dQvAToeoEa
         f6qST8pzq0AgEwhOPksdjvojiSbNGgybaJKtO2bAwu7CI+uzedFDYIu2FE9GRMenMRvQ
         reeA==
X-Forwarded-Encrypted: i=1; AL+hErFrU4W/6j0xmE7ry3g/lel8PtLeXogP7LtKHmx8y8WvJXbUWD8TZXZR0nc7ghcZ7omsw8JM3gHgK4b6AZjd8/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuCORDNsIBlzulFzv8Aq8rXSbp0Rg8oQ3l3QsSQlej16kjmXIa
	dIIZNnZVK9/EoA5GYFumWHkNJA2pNIZ4Lwxv8wjj890zKMaUKmBfpYmzSa+gqA==
X-Gm-Gg: AZFdTZd9vgMx0VsayALIhEc9xijmZqRUl5Vm5USswD3ZxvIBQ3pot6BPOGBbkNZoOIr
	nGCievhmzEO77OMaz/NkNIiSJbjYINkru7IO657umhn0dz8pT+mneCoIm/ttlWrdDPsNxyYdjPp
	bgW6uGj7j/13pwglexv5J5ognixL8V8cfq9QDWK6VO7mr824u7O8Fsg66H6hF6abJAc0C3gR29d
	ajs1+qoQzF/MPHV7Eh56Tbvck24MUESlIYqpzJgB9u2iZb8QUMjVcR6MA6tA3mdIQAbqRvn1ZG9
	lQvtxPQ75ftM83WBZKiPeNYKv5Sgw+VrX4dz5Z3DP4yHuDM0tQIH0WbCP7UGI2oUSJqSvBajbx6
	D6/d1xbASRLuMW1VcbVyV+iI/IE0jPGTVp0B1V5v7h26OIs8D6H4v8s0aK51K/uGtf7lOMWdnC7
	KjlgyYsQAslEp9t6jQLoXKR8yOguC6PnN59WQydtpnrKJ1msgk9bKeqbjxew/v4JPiC7iKxOFAk
	PZzcjxoPcjW+/kKhrWQE/Lg36UWFjqJbJwjauSDkc8J184NnWzkbIdSHlEKAnM9DopugXmgKGKj
	sWDUOoouvLhDfT+rreKf+v7iK0jfuvur55zBlNVAzx7Hv9abyNcgIsGglLk69rCJxIIblV4zZNQ
	0cb6B3fBX9YVk1oI+RYlJU7uEXpMnw/850mAehgNUpXjg0Slewgg659GY//ubRBXA
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr6097996eec.8.1797533734040;
        Thu, 17 Dec 2026 10:55:34 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm9555226eec.23.2026.12.17.10.55.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:55:33 -0800 (PST)
Message-ID: <386f6ddd-a386-4359-86be-c4783c6dbc69@gmail.com>
Date: Thu, 17 Dec 2026 10:55:32 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 06/11] selftests: drv-net: tc_flower_police:
 Test police parameters
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-7-mohsin.bashr@gmail.com>
 <179751860997.3147.5151441985546446790@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860997.3147.5151441985546446790@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The `peakrate` variant of `police_params()` in
>    tools/testing/selftests/drivers/net/hw/tc_flower_police.py sets the…
> - [Low] selftests: drv-net: multi-line stderr breaks KTAP output in
>    police_params()
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test police parameters
> 
> This commit adds a police_params test to tc_flower_police.py. It has
> variants for the pipe exceed action, peakrate, overhead and pkts_rate.
> Offloaded rules are expected to limit traffic as configured. If the
> device rejects the rule, the test reports an expected failure.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> index 00175747c4663..95f99bf0e1991 100755
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> @@ -67,9 +68,9 @@ def _add_secondary_addr(cfg, want=None):
>>       return addr
>>   
>>   
>> -def _police(rate_mbit):
>> +def _police(rate_mbit, extra="", exceed="drop"):
>>       return (f"action police rate {rate_mbit}mbit burst 1m "
>> -            "conform-exceed drop/ok")
>> +            f"conform-exceed {exceed}/ok {extra}")
> 
> [ ... ]
> 
>> +@ksft_variants([
>> +    KsftNamedVariant("exceed_pipe",
>> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
>> +                     f"{_police(RATE_MBIT // 2)}",
>> +                     RATE_MBIT + RATE_MBIT // 2),
>> +    KsftNamedVariant("peakrate",
>> +                     _police(OFFERED_MBIT * 2,
>> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
>> +                     RATE_MBIT),
> 
> [Severity: Medium]
> Does this variant actually test how peakrate is handled?
> 
> The committed rate here is OFFERED_MBIT * 2 (400mbit) with a 1m burst.
> The peakrate is RATE_MBIT (100mbit), and the offered load is 200 Mbit/s.
> At that load the committed bucket never limits the flow. A measured
> 100 Mbit/s therefore only shows that the device applies some 100 Mbit/s
> limit.
> 
> tcf_police_offload_act_setup() passes the two buckets to drivers as
> separate fields:
> 

This is deliberate. With rate below peakrate, a steady-rate measurement 
only sees the rate. A driver that accepts peakrate and ignores it would 
then pass. Setting peakrate below rate makes it the limiting bucket as 
opposed to the rate, so that case is caught.

> net/sched/act_police.c:tcf_police_offload_act_setup() {
>      ...
> 		entry->police.burst = tcf_police_burst(act);
> 		entry->police.rate_bytes_ps =
> 			tcf_police_rate_bytes_ps(act);
> 		entry->police.peakrate_bytes_ps = tcf_police_peakrate_bytes_ps(act);
>      ...
> 		entry->police.mtu = tcf_police_tcfp_mtu(act);
>      ...
> }
> 
> With rate set above peakrate, these broken drivers would all pass:
> 
> - A driver that swaps the fields, using peakrate_bytes_ps as the CIR with
>    the 1m burst and rate_bytes_ps as the PIR.
> - A driver that ignores rate and burst and polices only at peakrate.
> - A driver that sizes the peak bucket from burst instead of mtu.
> 
> In each case the extra 1m burst drains in about 0.08 s at a 100 Mbit/s
> surplus. That falls inside the omitted first interval, which _rx_ivals()
> discards:
> 
>                  for i in res["intervals"]
>                  if not i["sum"].get("omitted")]
> 
> Even if that interval were counted, the burst would add only about
> 1.6 Mbit/s over MEASURE_SEC. That is well within TOLERANCE.
> 
> The only peakrate bug this variant can catch is a driver that ignores
> peakrate entirely, which would show about 200 Mbit/s. That does not match
> the docstring, which says "A device that offloads the rule must limit the
> traffic as configured".
> 
> There is a second problem. Hardware with trTCM-style policers usually
> requires PIR >= CIR. A driver that correctly rejects this inverted setup
> gets reported as XFAIL, so its peakrate support is never tested.
> tcf_police_init() has no peakrate >= rate check, and neither does the
> test.
> 
> Would it be better to set rate below peakrate, as in the usual
> configuration?
> 
> This variant is unchanged at the end of the series ("selftests: drv-net:
> tc_flower_police: Test policing with RSS contexts").
> 
>> +    KsftNamedVariant("overhead",
>> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
>> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
> 
> [ ... ]
> 
>> @@ -333,6 +334,53 @@ def police_dst_prefix(cfg):
>>           ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
>>   
>>   
>> +def _xfail_rejected(cfg, err, pref, what):
>> +    reason = err.partition("\n")[0]
>> +    if _filter_info(cfg, pref) is not None:
>> +        raise KsftFailEx(f"Rejected {what} left behind: {reason}")
>> +    raise KsftXfailEx(f"{what} not offloaded: {reason}")
>> +
>> +
>> +@ksft_variants([
>> +    KsftNamedVariant("exceed_pipe",
>> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
>> +                     f"{_police(RATE_MBIT // 2)}",
>> +                     RATE_MBIT + RATE_MBIT // 2),
>> +    KsftNamedVariant("peakrate",
>> +                     _police(OFFERED_MBIT * 2,
>> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
>> +                     RATE_MBIT),
>> +    KsftNamedVariant("overhead",
>> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
>> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
>> +    KsftNamedVariant("pkts_rate",
>> +                     "action police pkts_rate 1000 pkts_burst 100 "
>> +                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
>> +])
>> +def police_params(cfg, action, expect):
>> +    """
>> +    Check police parameters beyond the rate and burst. A device that
>> +    offloads the rule must limit the traffic as configured. A device may
>> +    reject it, which is an expected failure. The test skips if tc
>> +    cannot add the action in software.
>> +    """
>> +    _setup_clsact(cfg)
>> +    rule, dst = _dst_ip_rule(cfg)
>> +
>> +    _check_baseline_rate(cfg)
>> +    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref 9 {rule} skip_hw "
>> +              f"{action}", fail=False)
>> +    if res.ret:
>> +        raise KsftSkipEx(f"tc cannot add the action: {res.stderr.strip()}")
>> +    tc(f"filter del dev {cfg.ifname} ingress pref 9")
>> +
>> +    added, err = _try_filter(cfg, rule, action, pref=10)
>> +    if not added:
>> +        _xfail_rejected(cfg, err, 10, "Police parameter")
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, expect, "policed flow")
>> +
>> +
>>   def main() -> None:
>>       """Ksft boilerplate main."""
>>       with NetDrvEpEnv(__file__, sw_test=False) as cfg:
> 
> [Severity: Low]
> When the skip_hw probe fails, police_params() puts the whole of
> res.stderr.strip() into the KsftSkipEx message. Can that break the KTAP
> output?
> 

This can be a problem with other tests as well so maybe we can handle 
this in ktap_result() as a separate fix?


