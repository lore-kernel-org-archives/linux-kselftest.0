Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476488;
	b=aGD4Y6LXt65UAZje5P4qN4ivYoFJqzdnbMbz7IbRW1dlfbunqlZ5Oc+wX4KgsHFtoh2A
	 PWehj3tKGpu5ozBHXQq+WFD+4Tfcu7lPeOhunjghKMppU1X3jvvHR/unQXOvkqTwfhWFg
	 b1TZ6IE9VWfS5pOjjHFMMhO7nbXzPZQlzuSsrWZiBM3MCJqWRzfNap3KYWHuG5I0u5JSH
	 mh68FbT6iB5polzdGdzXyTJWvGw8heo6p23IA43hxoWEztJiH8CvoZChTGYll17RDsov2
	 YTxQQtGUON7svquHC3Yl74Ft4a8/MPWZMRxFoC3puA+3Vml9SWZ9ZuffCDIEmnrJcjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
	b=d93vEfGvyD4SAogQMDoLSA7grKIZ7JmQ9UTiwjJnBO+59ItKLYNdcP7brIbxkuF5kOKw
	 LrG1/zRuDlFKx8HXjquJcR1dcobcIOJrsZXiqhXnN1Lyr290tREDcPPCmRgakr+ohg+kw
	 89On6ZDhP7TRTxXNj3HAeZrkQYwGQjGoSsmnK28yZt4YZeSht/M+JFr7jCu2b0STfKR/V
	 m6XlxucKmNLi0E1NOLyh64hIogA15c7ZORmVWr8VIJVYAYyZIaFqw+Cu1F9A18lPYBP8X
	 uDQ14QwHExfpADDY/MJ3AMG1R3FSClYli2lXYk8LYaUP+Y9opoRrtvcPlt+y125BDLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=R1F3vIUC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEBC606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 16:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEBC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=R1F3vIUC
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-682562fe257so1247489d50.0
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 08:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798476486; cv=none;
        d=google.com; s=arc-20260327;
        b=jd/fBvZwa/dF6x+iWJ6R/2c5duN1UKyEbVH9167a6UCXb75QGVZVZwhqPnX7TgLQGI
         aoJC3auTtk7GWhjg53vwXZ+/qILnKSL71RbEhviaP7vOTCIwXECxBCn3wFKZShDnf+Kt
         UKUhoRVNyKGnOtIL8dNj14wAs1UeoNDQRwbXLMb8vlD0OQOhbUg+VZ5esJPPheM40NWf
         YOxWWoUK0pJxUBOx5vQlS+qpSCTCUO6b97mnF+1EtbsqOkUHrx4fj93glaaFhUJ5fnmm
         RKYqrQoSI7AqGZH+JjY+iVm4XlE9EG0LcC8OoKfLrX6adaDtaWBMj8BVGDTy+9C5NR9D
         uZDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
        fh=BW+eIixmRTImHNQaT4foG1SDFS9XO64BWF/YhBn6cLE=;
        b=CXfvet8O0okrEPeLClHCTgjILl+vtxEWJpMepglSIfNUl4vuedxK5WYv16if0j0+q8
         +FhkpoSrDxyBXprz+4Vb9yLsD7+DOGK2pFh8Xi9JEShReGiQtlCJAt3lzfGm1R6EjWoT
         E7BXQwr8yYKvmM95E5R0vPxvXEO8ENWbUsGRcxRiuO0IHxFOB5xmy+fLyiw2bqRUqjbv
         NKU5uALK6R48Bqp3zlNX8XTmq8NKZnVUAM0kS6QiZY69VO4sxT7iyJKsBAQkE+65tCgm
         K0fxNcQ4Y1Ptmx9hZVXavEYpCUARV0tHw4fG8rF15k/6RpNPu0PKzsN7qM67jmr6VIjN
         DFtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798476486; x=1799081286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
        b=R1F3vIUCVsDVkshQAi9ahBat1x6t7eZhxn22NKmN8oSg604XAS9xfwoxztpyvszStX
         zSqftI4Zjc4yty0tBABKpWpdo0ln28DVdU5aqyMtIQBftkjzt4dkFwvbg5GQdh1+epyH
         UeEmKnz07AuGQvHRavcKetQw/Vw1gXU0OewbM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476486; x=1799081286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
        b=DAL+Ixb+7TiXU4kABGT7rS++PeHVZ7yHP582PPEbMdiomKYGW0wUECRR3VgLrJ2FPb
         srP8S/vjOFnFiAk0yXEfCsytfr2M9E/1MutoLuedJYmPDsc4EeSB2omMZTIWxz6w6GiO
         nZbGdFrC7WLDyl6kT28KlOw/8S2u15N82oHdEOaqjOWguQ0HHPCj/ykq9Xx7l3Njs/rG
         i1APOLTmsfHG0Ib1lfuY+RhZJzDfNFkZrP/V0T897WL/vy5ol9Oz4KTDRmoT2XLQlXY0
         tyIbxHafi1GqI38kfliLOB37HvVwXwqTQgxJXafqMnGJX0P0kjdSd5s0wXi/TKrx20qk
         95eg==
X-Forwarded-Encrypted: i=1; AL+hErFGOSvqtSxB83mKB2WNqWbeuqMZVO4vvQGRe/T5OdjJy2LtL6Uoji3fFiOmvt2Qx0VSMSOSHVmyvxBWeDgRKj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpDHeZAosh7IZ/wZlDmX9+KfZW1PdqVtA7J6MV1tLk1ctbAoS+
	SOEENJYM1v2NQA8kzy0vXdq6HE1Fa+S2CnflWri/phkd7DaFR/aHkdHL0FXXghiUdKnhSJW6V9E
	ZuOhIgdHyuO14RWpWLtzjN9U2lxChc22K/50Sxo5z
X-Gm-Gg: AZFdTZeYHxqrrgTO/o2zXfqDeaSkQCOJrOcJ3uA6/7yAOlsaFclPahQ53U36dAfbSSu
	ORRWOrhY1QuwIn6uB9s8vt8r+qeoQXaQDxYrPJkPvJpevfNMVfX5UtJjsHZv2dbZQQrWc/DYjJU
	UKkYy77VcyAM0ywJeTivbBWvdQIVkQgCrH+ODCfYfN/IJoW+d44V3uOiJ015JIgnzOdGWO3OzXh
	j8E0UF9juAPinx6lFWKTQiyBnD5pT+wfODb3WIlRY3yYjOqKPdQ2chiVByycE8RkvkI86Eoi840
	+e+4c2eNtrVdYBXO/NqQU4Tx1TwmzZ9tqy4uv6jcKijuEyTY8KPLYQj9q2Br7Vi1gmUEcJFEiJV
	8686zlwRcL8okcfficEGo1tBzRQhvt3/x1WJHXINA5xuBY/Oj4kNoQFU8W6yK1bC84OzrDm8n
X-Received: by 2002:a53:d015:0:b0:67d:e75f:123e with SMTP id
 956f58d0204a3-6820eb92931mr6203186d50.62.1798476485644; Mon, 28 Dec 2026
 08:48:05 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798346362.git.zhiqizhangg@gmail.com> <6219231d41ff15ff671e18e9304d75584ed981d6.1798346362.git.zhiqizhangg@gmail.com>
In-Reply-To: <6219231d41ff15ff671e18e9304d75584ed981d6.1798346362.git.zhiqizhangg@gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 13:47:54 -0300
X-Gm-Features: Aa3M54q3DuvST1r8pYMjmvyujydn1hn5xFKXgrNlIeCoj9vW8SZRlOPszeuu5yg
Message-ID: <CA+NMeC91nWzgyRK7v04XTC7kSW5K9HE5uX2AL68TqJHajw-maA@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net/sched: cbs: update all instances on link changes
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org, 
	xuanqiang.luo@linux.dev, jhs@mojatatu.com, jiri@resnulli.us, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 1:41=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com>=
 wrote:
>
> cbs_dev_notifier() stops at the first CBS instance attached to the
> notified device. Since new instances are added at the head of cbs_list,
> only the most recently created instance refreshes its port_rate on
> NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
> credits and packet transmission times using the previous link speed.
>
> Found by manual source inspection. Reproduce with two software CBS
> children under a prio root on a TAP device: cache a 10 Mbit/s link speed,
> change the advertised speed to 100 Mbit/s, then bring the device up or
> toggle its carrier. With a 50 Mbit/s idleslope, the older instance shapes
> at about 8.6 Mbit/s until identical CBS parameters are reapplied.
>
> The CBS instance list is updated by cbs_init() and cbs_destroy(), and
> traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
> mirroring the taprio list handling, and walk the list once under RTNL.
> Query the port rate lazily when the first matching instance is found,
> then store that same rate in every CBS instance attached to the notified
> device.
>
> Match the device through the CBS qdisc in q->watchdog.qdisc. The child
> qdisc can be noop_qdisc if cbs_graft() fails to allocate its default
> replacement; using the child's device would skip that CBS instance.
> Sashiko's automated review identified this allocation-failure case by
> source inspection.
>
> Keep cbs_set_port_rate() as the helper that stores the rate for an
> individual instance, and add cbs_get_port_rate() for the notifier path
> that needs to reuse one link-speed query across several instances.
>
> The regression selftest in the next patch fails both NETDEV_UP and
> NETDEV_CHANGE cases on the unpatched net base and passes both with this
> fix in arm64 QEMU. Both instances then shape at about 50 Mbit/s, while
> the unrelated-device control stays near 5 Mbit/s. The original regression
> was reproduced without kernel instrumentation or error injection.
>
> A separate failslab run forces the default-child allocation in cbs_graft(=
)
> to fail and verifies the noop child through rtnetlink. With that child in
> place during the notification, restoring only a FIFO child afterwards
> leaves both tests passing. Reverting only the notifier device lookup to
> the child makes both tests fail.
>
> Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
> Link: https://lore.kernel.org/netdev/179809838966.179043.3670436986782052=
813@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
