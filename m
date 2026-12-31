Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684096;
	b=KCdREfoETGOAFh1+tdvG2xI1npgryX8noub9Q57xK+E4AoIj+nw5kJ/pNlnlZyfHUwBN
	 rArhmpzxn4Mjy//4vRW8ou78r5LEyla1OGqa2RsvW1NIg+sguYP/W85YKwdRrndJm36c7
	 rZJWO90nIvoDe1aOwyi77v4EgQqdXZFZaKbfdjiVUoJcXOUxZxN4f0Pz0RRCaesRj8TAd
	 m5lr0o6yXYj+tE807d1/Aa+6OZlMyELSSsG0qtsalRBF8aZkeTsh7OIBqiSNKuE/z66ZD
	 XXT6ZWs+2ZYipbeej/ObEXq4J66tbNC6ZeEvZVRCsQbrRZh4rfeCUxsCaIY/O4pm+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684096;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QmfnK3SBulMFPRKtKqjQaClAmECBnBIWJpYaVJnKKzQ=;
	b=LJvh47aMBTxGd1VvRLDkFd/mYjLJlArmcuR/xeQbxuBBMgvo5CwtdlbsDYJiUGNW3/ea
	 slHgbrzIjp55IijHd4WvZDoSPxRcRU8EMeAVBBumS8MEhpr763FoQK3niQ6OL2qPRd/VA
	 l6qvm5qGVcAjqZmJavKSiB9ZgGHGpecfc16kGoqMMy4zTwZH8VSDt4mb+vc86qSW13AOo
	 PDlGy4B7Eji7Ab5ANCs7k+UzAqBTIdCHgcAiwP0V7INyKEs+6vG9ArAgBA+dV/57OXqL9
	 fWCKzCu9DUUtbqz/KlHADCpSM+XRbQiM65+6KbOgRLZcuc99qyuhe5Ox3IW/zx2+bmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYb6re9c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E811606A686;
	Thu, 31 Dec 2026 02:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYb6re9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9DE1F000DB;
	Thu, 31 Dec 2026 02:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798684096;
	bh=QmfnK3SBulMFPRKtKqjQaClAmECBnBIWJpYaVJnKKzQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LYb6re9cnD+wvT3MkqK1r49MNi/7gFAbvqvc5IWWH/mS0eYl3kIUowTtrfil63opn
	 YUUL/gm9wBU0qUKCOH/Sxj7/SndI+O48C4PwCKleH/+oWLpsSvMdUriptigjXJIBh1
	 skD//3CKY+dIwuqnYGkcnf5eN/Y73La51RQqdA5lLMRpBqjCwj+O1WQw1s+jpFg1MP
	 HtYQNQiFBq4p4JZ/xpe/X11QE/UZsJ7bipd+7brS6zSal5VEkF3whCJml4Qhbj+m3O
	 R7yuba9eh+aIG/TXc/rm2R/iwYjqWYjrCbQVTfXax6hMutYdQS7gnjAtckQuUszZ9c
	 GgsjUuOg6SNKQ==
Subject: Re: [PATCH net v3 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
From: netdev-bot+sashiko@kernel.org
To: pikaball@foxmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, victor@mojatatu.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeremy.Jean@oss.cyber.gouv.fr
Date: Thu, 31 Dec 2026 02:28:14 +0000
Message-ID: <179868409497.2435140.15824820272233738375@kernel.org>
In-Reply-To: <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
References: <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] tdc case 7e33 is named 'Nested QFQ agg_dequeue preserves outer
  active state on inner drop-on-peek', but it never checks that state.
- [Medium] tdc cases 7e31, 7e32 and 7e33 put traffic-dependent assertions
  in the 'setup' list ('tc -s qdisc show ... | grep -q ...' at lines…
- [Low] tdc case 7e33 in tools/testing/selftests/tc-testing/tc-
  tests/qdiscs/qfq.json can pass without reaching the inner…

--

selftests: tc-testing: add qfq reentrant qlen_notify tests

This commit adds three tdc regression tests to qfq.json for synchronous
qfq_qlen_notify() reentrancy during qfq_dequeue(). Cases 7e31 and 7e32 cover
drop-on-peek in qfq_peek_skb() with one and with multiple remaining
aggregates. Case 7e33 covers a nested qfq where qdisc_peek_len() in the inner
agg_dequeue() drops a trailing oversized packet.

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
What happens to the rest of the test batch if this grep -q in the 7e31 setup
list doesn't match?

The same question applies to the netem 20: and netem 30: backlog checks in the
7e32 setup, and to the bfifo 5: 'dropped 1,' check in the 7e33 setup.

When the expected backlog or drop count is absent, grep -q returns 1 and
prepare_env() raises PluginMgrTestFail. run_one_test() in tdc.py has no
try/finally around the setup call:

    pm.call_pre_case(tidx)
    prepare_env(tidx, args, pm, 'setup', "-----> prepare stage", tidx["setup"])

so the exception skips all of this:

    prepare_env(tidx, args, pm, 'teardown', '-----> teardown stage', tidx['teardown'], procout)
    pm.call_post_case(tidx)
    ...
    # Restore names
    NAMES['NS'] = ns
    NAMES['DEV0'] = dev0
    ...

test_runner() then catches the exception and breaks out of its loop, so the
remaining tests in the batch are reported as skipped.

In multiprocess mode, a worker that picks up another batch would also keep the
already suffixed NAMES entries. From reading the harness, the next test would
then derive device names such as v0p1id7e31idXXXX, which are over the 15
character limit, so device creation could fail as well.

The missing cleanup is existing tdc behaviour, but these checks depend on
packet timing and delivery rather than on configuration.

Could this state be checked through verifyCmd/matchPattern instead, so that a
mismatch is an ordinary test failure and cleanup still runs?

> +            "ping -c 1 -W 1 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true"
> +        ],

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

[Severity: Low]
Can 7e33 pass without reaching the inner agg_dequeue() drop it was written to
cover?

All the pings are masked with '|| true', and the only traffic check is that
bfifo 5: shows 'dropped 1,'. The 1200 byte packet exceeds the 1100 byte limit
on its own, so bfifo_enqueue() rejects it whether one or two 1000 byte packets
came before it.

>From reading the code, with both 1000 byte packets present the drop happens in
the intended place:

    inner qfq_dequeue()
      agg_dequeue()            <- takes the second 1000 byte packet
        qdisc_peek_len()       <- drops the 1200 byte packet

If one of the two '-s 958' pings emits no packet, the drop moves to:

    inner qfq_dequeue()
      qfq_peek_skb()           <- drops the 1200 byte packet

and the inner agg_dequeue() is never reached. The drop count is still 1, and
the final match on 'qdisc qfq 2: parent 1:1' still succeeds. In that sequence
a kernel without the fix would appear to pass too.

Would it make sense to also check that both 1000 byte packets were sent, for
example by matching 'Sent 2000 bytes 2 pkt (dropped 1,' on bfifo 5:?

> +        ],
> +        "cmdUnderTest": "$TC qdisc del dev $DUMMY parent 2:1",
> +        "expExitCode": "0",
> +        "verifyCmd": "$TC -s qdisc show dev $DUMMY",
> +        "matchPattern": "qdisc qfq 2: parent 1:1",

[Severity: Medium]
Does this pattern verify the behaviour in the test name, "preserves outer
active state on inner drop-on-peek"?

It matches whenever the outer qfq is still attached, so it doesn't show
whether class 2:1 stayed active. The test would catch the original list
corruption oops, but a silent loss of the outer activation looks like it would
go unnoticed.

For example, suppose qfq_dequeue() went back to calling qdisc_qlen_dec()
before agg_dequeue(), while this recheck in agg_dequeue() stayed:

    else if (cl->deficit < qdisc_peek_len(cl->qdisc) &&
             cl_is_active(cl)) {

>From reading the code, the sequence would be:

    outer agg_dequeue()
      qdisc_peek_len(qfq 3:)
        inner qfq_dequeue()        <- qlen decremented early, now 1
          inner agg_dequeue()      <- takes the second 1000 byte packet
            qdisc_peek_len()       <- drops the 1200 byte packet
              qdisc_tree_reduce_backlog()
                qfq_qlen_notify()  <- deactivates outer class 2:1

The second 1000 byte packet is then stored in the gso_skb list of qfq 3:, so
class 2:1 is inactive with a packet still queued.

The later delete of parent 2:1 returns early from qfq_qlen_notify():

    if (list_empty(&cl->alist))
        return;

so tc exits 0, the pattern still matches once, and the test passes.

Could the test match the qfq 2: backlog after the delete instead? By my
reading, the working case leaves the second packet held in qfq 2:, showing
'backlog 1000b 1p', while the regressed case has no backlog there.

> +        "matchCount": "1",

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A%40qq.com
