Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533339;
	b=g6gVm8dLsUU4AUr+Pv6c+UkvwnUo21kg8NgiWFcPR4Y4PrjxlehMdwrEsRtaKuFAQv9R
	 vqQ9aaN/kG36SskOSjZUckkYB9Lnavu1rAQNLakZIMuvOqy1bRwIcQ94PHdEC2Yb5Bbai
	 zvOSM6WLPhVyDlqNRjLmsSClM914396RLhMZSvOmQRnUhRpZ1IClQI/l5J8xnNE0SfQA2
	 ojItv6qQdmMnnyEWdeavHLfXVI7Vx1v0mDR3MQ5c7SNFp8V2oFQEOlAjHktwRmUEWx7sJ
	 crAW0B+hUgXqVTBvd5sc8QgnKKpCCE5C1X+ubHTyKQluUEtoS3YBiJY9mSQlukIedNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ArK2SP62NE6vx8HpPqSgdpd9i7I37M5HVmNSyXR4caY=;
	b=RqQN6KwsR3/QMdaVF2G2FOTXpZVW5n1mW/qbdUenU+KLuAjnV7WTXkQIX5vZIr+jP3Ej
	 YKJ3yVL2RPXqxyXBTczPdxTLkFmkD2497v/YFUDGCIZffXBDv0oJIb62KXnxoVAEq4sdr
	 oExfnThF8p+zlt63tEykHhAGRT2x9E8JHvXDlh5o72QKZ6xhYlzNhSQ33U312NA5FrFfm
	 Z5tzHrzV7ety1aXvcSTBJrnC7YQcNvDUsNPjeljfQ445Eba/Us6Q3+rJLTSJJ7RVdlHNN
	 hbUVZRXOcjEPQiNBSohc36p9MXP62XypTdEE0/DonOZGZJH3ALKZfaMaG3QE8fejlCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7T0opYi;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470E7606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470E7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7T0opYi
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so1402688eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533338; x=1798138138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ArK2SP62NE6vx8HpPqSgdpd9i7I37M5HVmNSyXR4caY=;
        b=A7T0opYiLO9FbnEE0AocussR/tdTytFu59g3LSBH4KpO2F+gfIAKsCOAg9e45ma1dm
         624BclLH3QC/kp28QHxX8CiAYL6Tu+YsEjqF04eU0DjvxQ4pMksIhFBqknhWMI+8aX6o
         b0sBR1XnOi0E9ct1v3h+fG0PDhDc7qAp05GbFy4W1uGYHtlDAtNAwmrmXsq7mMxunZch
         gFEaqBnMhfg9vRXbBj9czu2NmzAXkPoqS1nNVtuEZo4duJzKQw/L4mr8QO6BigzWuXKp
         LBmcRmreaTZ+avuIY15nXecQYD/ibGJY6qBwHcNbOyec7jeshJqxsX7R0yNmTjyE7K1M
         Dmuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533338; x=1798138138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ArK2SP62NE6vx8HpPqSgdpd9i7I37M5HVmNSyXR4caY=;
        b=fsiXgEmCr2AUCyPJ3oCjA7lJ5Ia/98hD9TNJ6gufAq+MIhWTOfLnSMmhMIzGZQok+x
         qpoxuUTJbvkRBE9r38baNCT/Qx9lxjuXevE39o/kGli+0V+6Km4zJMOzicFy66y60Bso
         Un+TgvVqDYiX+iT3bce88wY4kBf6u8aVynsxLzNNJrSxCa2W+CJWWnXoDNomDBPMI4r2
         oN+mk3aBMX2/ytVRvxQGFKDqaOvye7Yu+DTLZLVrrlXREGk/w+qwMZIJFnZqHybfhtgh
         By2qCCNtH8tq4Hn0LyrZ6bmKsEQhOJrJUHKWZ6mkkK/1ivfHZtZY/T4wZxUCh1lJs8hA
         kMRQ==
X-Forwarded-Encrypted: i=1; AL+hErFBpnmEf4OE/v7TTw4IK5mznM2pWtz4zyS5rfe2IFZtRv8dwem4FAzL+g/PgCTqT1OF5/O59v5dvHUTuW42/z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAWiFDIrYe8ARPvpaIkSMYU9BnOSIfRadSdWpWvY0+r1zukLXC
	UBTkStsT4kSDiIyupuaCeZJCiN7QTwkO6DBQ0MWQEe74ra6OK3gwH0Xq
X-Gm-Gg: AZFdTZeexELt/08XiTYTK6hurHRni3h5qvKMjARxWByvHXgLZik3YG+3qi/CqxbetB8
	SaRlRCF7s5ieS2IBDms/FdyHNkVAn7776NJz4WclNpbxbIHO5pdGf43bmbxWlXudA1dU9M4q9Vl
	Z0qhpRBiWEcH5cDVnvydeLXdJucGo8ke/FtGG2aNaiwJlITRguCa9yX+JdsteQLbLmiUU5wdFGz
	RbFgcybNPxed4fxdw/x9BRzJ5n6OcpJCtON8zHJtHJp+fEMC562hQJwdO3zwBSzkv2jn5CAb0cL
	LbH4GJ8HfjwkWteQBV1ib7VT0ZCeo4nuO74KfnphVlXr8cG4/3xfgZU20qXG96vYkWnfoaMxAOx
	6/ihXMRocdRftzAiZcIg5dLbKezp2Uq68omcJ6GH9QD9+c20oTrXAzhCMen2E4bQohwNJkMBZzu
	EIgh/K2eAEsXLPK5OnfsI217eQf5m4Bd57reYAaotHnm7SmcOuJEFBXdBBOHEn9iaXGXd7G0aIz
	9O0eD7ogJp57hBtwscLu9K10CbqJx8pWdzhuG8vleEzq5lsoia7RmiX9fYCODG8PNOUaiZd5J+x
	QtXlRLdr6Eqmk1ApoF+fNPTY+UhLThZyV3j6j4TQQpu+NDodYZoYRCFp3aPFN2tpsJs3iBXKH4N
	HDx3xA1fa/jKfZyeFzBW0YXHg0fOtBAKgIcmGulHWBnc=
X-Received: by 2002:a05:693c:2d94:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38a725857d9mr2831582eec.7.1797533338118;
        Thu, 17 Dec 2026 10:48:58 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm11725509eec.16.2026.12.17.10.48.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:48:57 -0800 (PST)
Message-ID: <a7d745bc-56eb-45ae-ac85-b973b8b6902a@gmail.com>
Date: Thu, 17 Dec 2026 10:48:56 -0800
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
Subject: Re: [PATCH net-next v3 02/11] selftests: drv-net: Add tc-flower
 police offload test
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-3-mohsin.bashr@gmail.com>
 <179751860610.3147.11892701455219500924@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860610.3147.11892701455219500924@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In tools/testing/selftests/drivers/net/hw/tc_flower_police.py,
>    _add_filter() (lines 51-54) raises KsftXfailEx("Rule not offloaded")…
> 
> --
> 
> selftests: drv-net: Add tc-flower police offload test
> 
> This adds tc_flower_police.py, a selftest for tc flower police offload.
> The first test, offload_flags, checks that a skip_sw rule is reported
> in_hw and that a skip_hw rule is not. Tests report XFAIL when the device
> does not offload the rule or hw-tc-offload cannot be enabled.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> new file mode 100755
>> index 0000000000000..fb4fe2ec6901b
>> --- /dev/null
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> +def _try_filter(cfg, rule, action, pref):
>> +    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref {pref} handle 1 "
>> +              f"{rule} skip_sw {action}", fail=False)
>> +    if res.ret == 0:
>> +        defer(cmd, f"tc filter del dev {cfg.ifname} ingress pref {pref}",
>> +              fail=False)
>> +    return res.ret == 0, res.stderr.strip()
>> +
>> +
>> +def _add_filter(cfg, rule, action, pref):
>> +    added, err = _try_filter(cfg, rule, action, pref)
>> +    if not added:
>> +        raise KsftXfailEx(f"Rule not offloaded: {err}")
> 
> [Severity: Low]
> Can this report XFAIL for failures that have nothing to do with device
> offload capability?
> 
> _add_filter() raises KsftXfailEx whenever the skip_sw "tc filter add"
> exits non-zero, and it never looks at the error. The commit message says
> XFAIL means "the device does not offload the rule". The same path is also
> taken when:
> 
>    - act_police or cls_flower is not built or cannot be loaded
>    - the tc binary cannot parse the police syntax
>    - a driver that used to offload this rule now returns an error
> 
> The last case hides a driver regression. A FAIL would be the expected
> result there.
> 
> offload_flags() adds the software-only sanity rule after the skip_sw rule:
> 

The test's config lists CONFIG_NET_CLS_FLOWER and CONFIG_NET_ACT_POLICE, 
so on a correctly configured system I expect a refusal to come from the 
device.

Regarding XFAIL hiding regressions, I'd expect the CI to catch such 
regressions per device. The reason is same would hold if we used SKIP, 
which would also hide regressions. If we used FAIL instead, devices that 
do not support the feature would always FAIL rather than XFAIL.

>> +    _add_filter(cfg, hw_rule, _police(100), pref=10)
>> +    _check_in_hw(cfg, 10)
>> +    # A software-only rule only needs flower and act_police
>> +    tc(f"filter add dev {cfg.ifname} ingress pref 11 {sw_rule} skip_hw "
>> +       f"{_police(100)}")
> 
> So a kernel config or tc userspace problem stops at the XFAIL in
> _add_filter() and never reaches the skip_hw rule. It never gets reported
> as SKIP or FAIL.
> 
> This is still present at the end of the series. offload_flags() does not
> change, and police_rate, police_isolation, police_dst_prefix,
> police_independent, police_delete, police_channels, police_ring_size,
> police_rss_ctx and police_link_flap all reuse _add_filter().
> 
> The later commit "selftests: drv-net: tc_flower_police: Test police
> parameters" already handles this in police_params(). It adds a skip_hw
> rule first and skips if that fails.
> 
> Could offload_flags() and the other users of _add_filter() do the same?
> Adding the skip_hw rule before the skip_sw one would work. So would a
> software check that the action can be created, done before a skip_sw
> failure is treated as XFAIL.
> 
> [ ... ]
> 

