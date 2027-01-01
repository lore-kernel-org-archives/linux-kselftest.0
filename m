Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771558;
	b=ordqJSjn59dvWGhrp/nrEc+67NJAGfDym7jn7/diSuIc7bl3GA+rMGsBa0Syy1GDUGAi
	 QMKmKgnBf1jHm2GQF+yKprBWmSHlrY6mN0Bqid4NCchltV3USMvvNobuCWdtMl8eZxNY2
	 cyR2toThaIgM3UxXIxvXvU+TGfwXaNuXeOmemiWbdcoouncrNqR6tmkOFrU+D7xCQ3+qL
	 Q1cvNYOgvClR/SXFHmcL9oV0miMkz5DqNCqR+/FoeQMtWOfDpSSbP8WoKA2of640CEQ/Q
	 jLGDMB/yYd0vDMQRPTVWwMtwyeoYmaaBsXGE7EKQ5pioKUrFKELVqmYBTF7PJlUYV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771558;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oTR/CmLHj+x4PgtrNxePt5T5M5OqC0gRqhGQJL+mtSw=;
	b=mYazZ4t3OJ4g1JSuzVQF/pIwqtydWlty4KR5tPt+HlSWfgGtbc5OSTIPIAMt+89RcQSo
	 qSq26vQ2RsBtAciI/77WlA5fbUG1NAfci+9I3pZYrKpIWTpHIZ9WgmSz1vetVnhgiGBaa
	 qXfPTd1kw1ifPbEfutHblXNbJusCHugcdD3JkcKbzoYPGbrlsQWjuZIuupdKBe7Dlr+u5
	 y4IYwFQQnTj2XxrCMMynESQzPxsFosMnRbcVLQjNXAxZYnrzhZb5z43ZUW7luxkZSOP82
	 PcUoohpgCwBZiU46+dO6X+XdxKI3kRqNlJWRevt6IZyZCqh5mdXtfkTUZqXuzuKBTjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lllg62gL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31914606A31F;
	Fri,  1 Jan 2027 02:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lllg62gL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521F21F000C4;
	Fri,  1 Jan 2027 02:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798771558;
	bh=oTR/CmLHj+x4PgtrNxePt5T5M5OqC0gRqhGQJL+mtSw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lllg62gLcbinSExY1ltK8DqTY0KkxWVmzIOmB1x65AY7wmR+fgMsWNbtFfl8kAbI5
	 XPwhS+SJzgi0Tbh9b0jx8rRkjdsR7VtoFE/vrtEp+mJCu7NEl5eh3YwJK4ixeQeeOW
	 P5Nqsq6VOeDtcL5o8qmY21cMtUwbwCXS5hcfP2T1OHpc3NEM+bo/QO7H6il8udkHwQ
	 DBBtGdyTMNFTh63lJt1vxt5wT4CQIw4eiA32CdAhXYoVoNp2k9EOIg6iopuQu8AlCD
	 XO6F8dYuI6Wxqdd8y5YoSjJu7l9gyuUHI9ejjWbTUV3VWcctNnd9p3anfNzSxcXjdN
	 Z98xmGgQs2fCQ==
Subject: Re: [PATCH net v4 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
From: netdev-bot+sashiko@kernel.org
To: pikaball@foxmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, victor@mojatatu.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeremy.Jean@oss.cyber.gouv.fr
Date: Fri, 01 Jan 2027 02:45:56 +0000
Message-ID: <179877155693.2435140.2148419491057981611@kernel.org>
In-Reply-To: <tencent_D6DD9AEF93ABF2ACCA68B54E475B848BE70A@qq.com>
References: <tencent_D6DD9AEF93ABF2ACCA68B54E475B848BE70A@qq.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] Test 7e33 (tools/testing/selftests/tc-testing/tc-
  tests/qdiscs/qfq.json) can pass without reaching the path it was…
- [Medium] Test 7e33 is named "Nested QFQ agg_dequeue preserves outer
  active state on inner drop-on-peek", but it never checks the outer…
- [Medium] Tests 7e31, 7e32 and 7e33 put runtime pass/fail checks (`... |
  grep -q ...`) in the "setup" array.

Unanswered issues:
- [Medium] Tests 7e31 and 7e32 claim that "QFQ dequeue handles reentrant
  qlen_notify" with remaining aggregates, but they verify only that…

--

selftests: tc-testing: add qfq reentrant qlen_notify tests

This commit adds three tdc regression tests to qfq.json covering synchronous
qfq_qlen_notify() reentrancy during qfq_dequeue(). Tests 7e31 and 7e32 cover a
drop-on-peek in qfq_peek_skb() with one or more remaining aggregates, and 7e33
covers a nested qfq where the qdisc_peek_len() call in the inner agg_dequeue()
drops a trailing oversized packet.

> diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
> index c956439298414..4785b1012a2c2 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
> @@ -276,5 +276,123 @@
>          "teardown": [
>              "$TC qdisc del dev $DUMMY handle 1: root qfq"
>          ]
> +    },
> +    {
> +        "id": "7e31",
> +        "name": "QFQ dequeue handles reentrant qlen_notify with one remaining aggregate",

[ ... ]

> +            "ping -c 1 -W 1 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",
> +            "$TC -s qdisc show dev $DUMMY | grep -A 3 'qdisc netem 20:' | grep -q 'backlog [1-9]'",

[Severity: Medium]
Can a miss in this grep cause unrelated tests to be skipped?

The check is in the setup array, where prepare_env() in tdc.py treats a
non-zero exit status as fatal:

        if proc and (proc.returncode not in exit_codes):
            ...
            raise PluginMgrTestFail(

test_runner() catches that exception, breaks out of its loop and records all
remaining tests in the run or batch as skipped.

One way to get here is a ping that is missing or cannot send. The || true
hides that error, and the grep that follows then aborts the batch.

The same pattern is used in the 7e32 setup for netem 20: and netem 30:, and in
the 7e33 setup for the bfifo 5: drop check.

Could these checks move to verifyCmd/matchPattern, so that a miss fails only
the test concerned? Tool availability could be handled through dependsOn.

> +            "ping -c 1 -W 1 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true"
> +        ],
> +        "cmdUnderTest": "$TC qdisc del dev $DUMMY parent 1:2",
> +        "expExitCode": "0",
> +        "verifyCmd": "$TC -s qdisc show dev $DUMMY",
> +        "matchPattern": "qdisc pfifo 11: parent 10:1 limit 0p\\s+Sent 0 bytes 0 pkt \\(dropped 1,",

[Severity: Medium]
Is this pattern enough to show that qfq_dequeue() handled the reentrant
qlen_notify? The same matchPattern is used in 7e32.

pfifo 11: has limit 0, so it always drops the packet handed to it by
netem_dequeue(). That drop is counted before control returns to qfq_dequeue()
and reaches the revalidation there:

		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
			goto retry;

The surviving classes, 1:2 in 7e31 and 1:2 and 1:3 in 7e32, all sit behind
netem delay 10000ms. None of their packets is ready to send during the test,
and nothing checks that these classes are still scheduled or served.

Would the tests still pass if the remaining aggregates stalled, for example if
the goto retry were a return NULL instead?

A regression that only triggers DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) in
qfq_dequeue() would also pass. The tests do not look for the warning, and
tools/testing/selftests/tc-testing/config does not enable CONFIG_DEBUG_NET.

Could a surviving class with an immediately sendable packet be added, with a
check on its sent counter?

> +        "matchCount": "1",

[ ... ]

> +    {
> +        "id": "7e33",
> +        "name": "Nested QFQ agg_dequeue preserves outer active state on inner drop-on-peek",

[ ... ]

> +            "$TC qdisc add dev $DUMMY parent 4:1 handle 5: bfifo limit 1100",

[ ... ]

> +            "ping -c 1 -W 1 -s 958 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true",
> +            "ping -c 1 -W 1 -s 958 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true",
> +            "ping -c 1 -W 1 -s 1158 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true",
> +            "$TC qdisc change dev $DUMMY root handle 1: tbf rate 400bit burst 2600b limit 20000",
> +            "ping -c 1 -W 1 -s 22 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",
> +            "$TC -s qdisc show dev $DUMMY | grep -A 2 'qdisc bfifo 5:' | grep -q 'dropped 1,'"

[Severity: Medium]
Can 7e33 pass without reaching the qdisc_peek_len() call in the inner
agg_dequeue()?

The -s 1158 ping produces a 1200 byte packet, which exceeds the bfifo limit of
1100 on its own. It is dropped whichever peek pulls it out of netem 4:, so
'dropped 1,' does not identify the path that was taken.

The targeted call in agg_dequeue() needs a successful dequeue that leaves the
child queue non-empty:

	else if (cl->deficit < qdisc_peek_len(cl->qdisc)) {

If one or both of the -s 958 pings fail to transmit, the oversized packet is
instead dropped from qfq_peek_skb() in the inner qfq_dequeue(). The || true
hides the ping failure, the drop count is still 1, the delete still succeeds
and the final pattern still matches.

Could the test also check that the two smaller packets went through bfifo 5:,
for example using its sent counter or the netem/qfq counters?

> +        ],
> +        "cmdUnderTest": "$TC qdisc del dev $DUMMY parent 2:1",
> +        "expExitCode": "0",
> +        "verifyCmd": "$TC -s qdisc show dev $DUMMY",
> +        "matchPattern": "qdisc qfq 2: parent 1:1",

[Severity: Medium]
Does this pattern verify the outer active state mentioned in the 7e33 test
name?

The "qdisc qfq 2: parent 1:1" line is present from the moment setup creates
the outer qfq, and deleting the child qdisc at parent 2:1 does not remove it.

The exit code of the delete does not appear to help either. If class 2:1 had
already been wrongly deactivated, qfq_qlen_notify() would return early:

	if (list_empty(&cl->alist))
		return;

The delete would then still exit 0 and the pattern would still match. The
original crash on teardown should still be caught, but would a regression that
loses the outer state without crashing go unnoticed?

Could the test check that the packet left under 2:1 is served afterwards, or
compare the qlen, backlog and sent counters of qfq 2: and qfq 3: before the
delete?

> +        "matchCount": "1",

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_C04E4758648883DD6AED07A946AC726B350A%40qq.com
