Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447662;
	b=efq+w/WM6999PfEow2zid9KEms9F2qrPPdVOUZK3pNMnDoQihDgjLBkGUkm/1rKhiDwB
	 JZ6+BB6AdrFErtyd2udFiAIJOl94ykMxvLNJn0N9zfR7aps7FV++JSDskBfIv2W7mxxl/
	 uxSTJ9LF+jsid0XKWlbSoUwwjuY9J3U5tcr1A5E9HE3QNZm0y+LZ0jtANnKja7Utsckby
	 SboDB5Tm4/Wbr/iMpxX+jaRKr3sgZcm2OhcXxpW1Fj474DNg8B1DQd9/L46wZfRf4nk36
	 EviqTAzEpY4mWIzTuwyoakAmI6KShTzGYTLO6f2w1NZww1btaMvZ2zGjEKil9ZXVVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447662;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ykK+xUfRl7j3HkUV9EPkrYSHA0qfnr2Xt+tgUxFcU0k=;
	b=tE2tpkKuZLKPZNy48cWZB1+kv0nNKsgQYnllOwYoUKbsCnFHkwMl/Ef9vPhdd221LPwd
	 T0+NtWzGMct7RIXYzynkY6mxZwCCnRsMqUWrbcRQXZYjelQW+g7SlI7sRtf2UtuKl4eLH
	 cRiC5TjPcTIgydL3ecY4vL9gPEprgWt75MHzNhGiwmXmzQNhB/wA8Hwy1uu/s6f6DFUD6
	 kwoDvlEKCguruPOqkomWjHzITkWw+7Ie70dV/1J9y1bSXclQhwiT7yOuu0d+e5/Fu04Pp
	 YVbTE+a41l64CqiXQtKdv7rSKIf2gSO2s9JlsmNHjTnc6qS/tvap3UJi5+xAToPCipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/uC9j8E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56155606A32E;
	Wed, 16 Dec 2026 19:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/uC9j8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F311F01562;
	Wed, 16 Dec 2026 19:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447662;
	bh=ykK+xUfRl7j3HkUV9EPkrYSHA0qfnr2Xt+tgUxFcU0k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f/uC9j8ErocnLJYVMho/ZKdYtnFCY6btEFillIOW56W2ErzHIGiSu9EsgEzdSsnnE
	 9CG6mgsZE/RQDbEDS5FTxcYJtgMQYzOKO7cwnMDpAnP1iZrdKKe8n6kGEIF19z6rJI
	 0XfXV1/kYxIQb0H6J1Xq6JN4EiaaUWy7eynJyezn0JpPymHqfTzEFi82yhM7oUiH3c
	 7NAlwYoOkNAEx1FkAprvTuAXY50BG6Y988mtd/aOwvDqNZR9AjOSCSBl+wKEqaHmsA
	 JthXGJVfKAGUkcMg3Zlu4nHl3Ikm+StdTeiTz0sWoyuPWRtb9n/a/iDFjdVnbzs+G3
	 nRxJcGuwsq2Pw==
Subject: Re: [PATCH net-next v12 2/4] selftests: tc-testing: add fq_pie
 per-flow class stats test
From: netdev-bot+sashiko@kernel.org
To: hemendranaik@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 jhs@mojatatu.com, shuah@kernel.org, donald.hunter@gmail.com, ast@fiberby.net,
 toke@redhat.com, liuhangbin@kylinos.cn, j.koeppeler@tu-berlin.de,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 vishy0777@gmail.com, tahiliani@nitk.edu.in
Date: Wed, 16 Dec 2026 19:01:00 +0000
Message-ID: <179744766041.3136.15998218441928855786@kernel.org>
In-Reply-To: <20261215185434.389210-3-hemendranaik@gmail.com>
References: <20261215185434.389210-3-hemendranaik@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Test 83c0 in tools/testing/selftests/tc-testing/tc-
  tests/qdiscs/fq_pie.json does more than the commit message says, and…

--

selftests: tc-testing: add fq_pie per-flow class stats test

This commit adds tc-testing case 83c0. The test builds a TBF + fq_pie
hierarchy on $DUMMY, sends ping traffic through it, and checks the output of
tc -s class show. The per-flow counters are printed by a companion iproute2
change, which is not part of this series.

> diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
> index 229fe1bf4a906..15b2667285eb4 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
> @@ -40,5 +40,32 @@

[ ... ]

> +    {
> +        "id": "83c0",
> +        "name": "FQ-PIE class stats accessible via tc class show",
> +        "category": [
> +            "qdisc",
> +            "fq_pie"
> +        ],
> +        "plugins": {
> +            "requires": "nsPlugin"
> +        },

[ ... ]

> +        "cmdUnderTest": "$TC -s class show dev $DUMMY",
> +        "expExitCode": "0",
> +        "verifyCmd": "$TC -s class show dev $DUMMY",
> +        "matchPattern": "class fq_pie 2:[0-9]+ .*prob .*delay .*deficit",
> +        "matchCount": "1",

[Severity: Medium]

The commit message says the test checks that tc -s class show "reports an
fq_pie class". This pattern also requires the prob, delay and deficit labels.
Is that intended?

Only the companion iproute2 change "tc: fq_pie: add support for printing
per-flow PIE statistics" prints those labels.

An older tc still decodes the class xstats from fq_pie_dump_class_stats() with
the legacy fq_pie_print_xstats(). The kernel change "net/sched: sch_fq_pie:
add per-flow statistics via class ops" notes that older tc reads only the
first 36 bytes. Those bytes are zero for class dumps, so tc prints an
all-zero qdisc-style block that has none of the labels.

On that setup, re.findall() returns zero matches. run_one_test() in tdc.py
then reports a failure instead of a skip:

    if len(match_index) != int(tidx["matchCount"]):
        res.set_result(ResultState.fail)

As a result, any tdc run on a kernel with this series and an iproute2 without
the companion change would report 83c0 as a regression.

Could this test add a dependsOn probe? Other tests that need newer iproute2
output already do this, such as actions/mirred.json and
actions/tunnel_key.json:

    "dependsOn": "$TC actions add action mirred help 2>&1 | grep -q blockid",

The other option is to reduce the pattern to the class line, which is what
the commit message describes.

In either case, could the commit message state the iproute2 dependency?

> +        "teardown": [
> +            "$TC qdisc del dev $DUMMY handle 1: root",
> +            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
> +        ]
>      }
>  ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215185434.389210-1-hemendranaik%40gmail.com
